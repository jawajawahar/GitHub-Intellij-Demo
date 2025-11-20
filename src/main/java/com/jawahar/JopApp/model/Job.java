package com.jawahar.JopApp.model;

import jakarta.persistence.*;

@Entity
public class Job {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String title;
    private String company;

    @Column(length = 2000)
    private String description;

    @Column(nullable = false)
    private String companyEmail;

    public Job() {}

    public Job(String title, String company, String description, String companyEmail) {
        this.title = title;
        this.company = company;
        this.description = description;
        this.companyEmail = companyEmail;
    }

    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getCompany() {
        return company;
    }

    public String getDescription() {
        return description;
    }

    public String getCompanyEmail() {
        return companyEmail;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public void setCompany(String company) {
        this.company = company;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setCompanyEmail(String companyEmail) {
        this.companyEmail = companyEmail;
    }
}
