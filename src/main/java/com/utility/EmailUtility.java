
package com.utility;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtility {

	public static void sendOTP(String recipientEmail, String otp)
			throws MessagingException {

		// Read Gmail credentials from environment variables
		String senderEmail = System.getenv("TASTUP_EMAIL");
		String appPassword = System.getenv("TASTUP_EMAIL_APP_PASSWORD");

		if (senderEmail != null) {
			senderEmail = senderEmail.trim();
		}
		if (appPassword != null) {
			appPassword = appPassword.replaceAll("\\s+", "").trim();
		}

		if (senderEmail == null || senderEmail.isEmpty()
				|| appPassword == null || appPassword.isEmpty()) {
			throw new IllegalStateException(
					"Email credentials are not configured.");
		}

		final String configuredSenderEmail = senderEmail;
		final String configuredAppPassword = appPassword;

		Properties properties = new Properties();

		properties.put("mail.smtp.host", "smtp.gmail.com");
		properties.put("mail.smtp.port", "587");
		properties.put("mail.smtp.auth", "true");
		properties.put("mail.smtp.starttls.enable", "true");
		properties.put("mail.smtp.connectiontimeout", "30000");
		properties.put("mail.smtp.timeout", "30000");
		properties.put("mail.smtp.writetimeout", "30000");

		Session session = Session.getInstance(properties,
				new Authenticator() {
			@Override
			protected PasswordAuthentication getPasswordAuthentication() {
				return new PasswordAuthentication(
						configuredSenderEmail, configuredAppPassword);
			}
		});

		Message message = new MimeMessage(session);

		message.setFrom(new InternetAddress(senderEmail));
		message.setRecipients(
				Message.RecipientType.TO,
				InternetAddress.parse(recipientEmail));

		message.setSubject("TastUp - Password Reset OTP");

		message.setText(
				"Hello,\n\n"
						+ "Your TastUp password reset OTP is: " + otp
						+ "\n\nThis OTP is valid for 5 minutes."
						+ "\n\nIf you did not request this, please ignore this email."
				);

		Transport.send(message);
	}
}
