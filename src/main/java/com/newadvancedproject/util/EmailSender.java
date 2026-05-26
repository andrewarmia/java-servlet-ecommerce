package com.newadvancedproject.util;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Map;

public class EmailSender {
  // Set via environment variable BREVO_API_KEY (never commit real keys)
    private static final String API_KEY = System.getenv("BREVO_API_KEY") != null
            ? System.getenv("BREVO_API_KEY") : "YOUR_BREVO_API_KEY_HERE";
    private static final String SENDER_EMAIL = "andrewarmia@gmail.com";
    private static final String SENDER_NAME = "Elexy Shop";
    private static final String API_URL = "https://api.brevo.com/v3/smtp/email";

    public String sendEmail(String recipientEmail, EmailType emailType, Map<String, String> placeholders)
            throws IOException, InterruptedException {

        String subject = fillPlaceholders(emailType.getSubject(), placeholders);
        String message = fillPlaceholders(emailType.getMessage(), placeholders);

        String requestBody = buildRequestBody(recipientEmail, subject, message);

        HttpClient client = HttpClient.newHttpClient();
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(API_URL))
                .header("Content-Type", "application/json")
                .header("api-key", API_KEY)
                .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                .build();

        HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() >= 200 && response.statusCode() < 300) {
            return response.body();
        } else {
            throw new RuntimeException("Email sending failed. Status: " + response.statusCode() +
                    ", Response: " + response.body());
        }
    }

    private String fillPlaceholders(String template, Map<String, String> placeholders) {
        String result = template;
        if (placeholders != null) {
            for (Map.Entry<String, String> entry : placeholders.entrySet()) {
                result = result.replace("[" + entry.getKey() + "]", entry.getValue());
            }
        }
        return result;
    }

    private String buildRequestBody(String recipientEmail, String subject, String message) {
        return String.format(
            "{" +
              "\"sender\":{" +
                "\"name\":\"%s\"," +
                "\"email\":\"%s\"" +
              "}," +
              "\"to\":[{\"email\":\"%s\"}]," +
              "\"subject\":\"%s\"," +
              "\"htmlContent\":\"%s\"" +
            "}",
            SENDER_NAME,
            SENDER_EMAIL,
            recipientEmail,
            escapeJson(subject),
            escapeJson(message)
        );
    }

    private String escapeJson(String input) {
        return input.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "<br>")
                .replace("\r", "")
                .replace("\t", "    ");
    }
}