package com.nextaction.model;

/**
 * Goal.java
 * Represents a user's goal with category, priority and available time.
 */
public class Goal {

    private String id;
    private String title;
    private String category;   // HEALTH, CAREER, LEARNING, PERSONAL, FINANCE
    private String priority;   // HIGH, MEDIUM, LOW
    private int availableMinutes;
    private String description;

    public Goal() {}

    public Goal(String id, String title, String category,
                String priority, int availableMinutes, String description) {
        this.id = id;
        this.title = title;
        this.category = category;
        this.priority = priority;
        this.availableMinutes = availableMinutes;
        this.description = description;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public int getAvailableMinutes() { return availableMinutes; }
    public void setAvailableMinutes(int availableMinutes) { this.availableMinutes = availableMinutes; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
