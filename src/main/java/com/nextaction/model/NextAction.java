package com.nextaction.model;

/**
 * NextAction.java
 * Represents ONE recommended next action for a given goal + time.
 */
public class NextAction {

    private String action;        // The ONE next action to take
    private String why;           // Why this action right now
    private int estimatedMinutes; // How long it takes
    private String tip;           // A productivity tip
    private String category;      // Category icon reference
    private String energy;        // HIGH, MEDIUM, LOW energy required

    public NextAction() {}

    public NextAction(String action, String why, int estimatedMinutes,
                      String tip, String category, String energy) {
        this.action = action;
        this.why = why;
        this.estimatedMinutes = estimatedMinutes;
        this.tip = tip;
        this.category = category;
        this.energy = energy;
    }

    public String getAction() { return action; }
    public void setAction(String action) { this.action = action; }

    public String getWhy() { return why; }
    public void setWhy(String why) { this.why = why; }

    public int getEstimatedMinutes() { return estimatedMinutes; }
    public void setEstimatedMinutes(int estimatedMinutes) { this.estimatedMinutes = estimatedMinutes; }

    public String getTip() { return tip; }
    public void setTip(String tip) { this.tip = tip; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getEnergy() { return energy; }
    public void setEnergy(String energy) { this.energy = energy; }
}
