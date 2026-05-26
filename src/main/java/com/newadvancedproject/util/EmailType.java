package com.newadvancedproject.util;

public enum EmailType {
    ORDER_CONFIRMATION(
        "Your Elexy Order Confirmation",
        "<h2>Thank you for your purchase, [username]!</h2>" +
        "<p>Your order has been placed successfully.</p>" +
        "<p><b>Order Details:</b><br>[orderDetails]</p>" +
        "<p>Total: <b>$[total]</b></p><br><p>We appreciate your business!</p>"
    );

    private final String subject;
    private final String message;

    EmailType(String subject, String message) {
        this.subject = subject;
        this.message = message;
    }

    public String getSubject() { return subject; }
    public String getMessage() { return message; }
}