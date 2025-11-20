package com.jawahar.JopApp;

import com.jawahar.JopApp.model.Job;
import com.jawahar.JopApp.repository.JobRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@Controller
public class JobController {

    private final JobRepository jobRepository;
    private final JavaMailSender mailSender;

    @Autowired
    public JobController(JobRepository jobRepository, JavaMailSender mailSender) {
        this.jobRepository = jobRepository;
        this.mailSender = mailSender;
    }


    @GetMapping({"/", "/home"})
    public String home(Model model) {
        List<Job> recent = jobRepository.findTop6ByOrderByIdDesc();
        model.addAttribute("recentJobs", recent);
        return "home";
    }


    @GetMapping("/addjob")
    public String addJobForm() {
        return "addjob";
    }

    @PostMapping("/addjob")
    public String saveJob(@RequestParam String title,
                          @RequestParam String company,
                          @RequestParam String companyEmail,
                          @RequestParam String description) {

        Job job = new Job(title, company, description, companyEmail);
        jobRepository.save(job);

        return "redirect:/alljobs";
    }


    @GetMapping("/alljobs")
    public String allJobs(Model model,
                          @RequestParam(required = false) String company,
                          @RequestParam(required = false) String title) {

        List<Job> jobs = jobRepository.findAll();

        if (company != null && !company.isEmpty()) {
            jobs = jobs.stream()
                    .filter(j -> j.getCompany().toLowerCase().contains(company.toLowerCase()))
                    .collect(Collectors.toList());
        }

        if (title != null && !title.isEmpty()) {
            jobs = jobs.stream()
                    .filter(j -> j.getTitle().toLowerCase().contains(title.toLowerCase()))
                    .collect(Collectors.toList());
        }

        model.addAttribute("jobs", jobs);

        List<String> companies = jobRepository.findAll()
                .stream()
                .map(Job::getCompany)
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        model.addAttribute("companies", companies);

        return "alljobs";
    }


    @PostMapping("/apply")
    public String applyJob(@RequestParam Long jobId,
                           @RequestParam String name,
                           @RequestParam String email,
                           @RequestParam(required = false) String coverLetter) {

        Job job = jobRepository.findById(jobId).orElse(null);
        if (job == null) return "redirect:/alljobs";

        SimpleMailMessage msg = new SimpleMailMessage();
        msg.setTo(job.getCompanyEmail());
        msg.setSubject("New Application for: " + job.getTitle());

        String body = "Applicant Name: " + name + "\n"
                + "Applicant Email: " + email + "\n\n"
                + "Cover Letter:\n" + coverLetter;

        msg.setText(body);

        mailSender.send(msg);

        return "redirect:/alljobs";
    }


    @GetMapping("/contact")
    public String contactForm() {
        return "contact";
    }

    @PostMapping("/contact")
    public String submitContact(@RequestParam String name,
                                @RequestParam String email,
                                @RequestParam String message,
                                Model model) {

        SimpleMailMessage mail = new SimpleMailMessage();
        mail.setTo("jawajawaharsha@gmail.com");
        mail.setReplyTo(email);
        mail.setSubject("Contact Message from Job Portal");
        mail.setText("Name: " + name + "\nEmail: " + email + "\n\n" + message);

        mailSender.send(mail);

        model.addAttribute("success", "Message sent successfully!");
        return "contact";
    }


    @GetMapping("/about")
    public String about() {
        return "about";
    }
}
