package com.gr25.thinkpro.domain.entity;

import com.gr25.thinkpro.domain.entity.common.DateAuditing;
import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "data_jobs")
public class DataJob extends DateAuditing implements Serializable {
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "data_job_id")
    private Long dataJobId;

    @Column(name = "job_type", nullable = false, length = 30)
    private String jobType;

    @Column(name = "data_type", nullable = false, length = 40)
    private String dataType;

    @Column(name = "entity_name", nullable = false, length = 40)
    private String entityName;

    @Column(name = "file_name", nullable = false)
    private String fileName;

    @Column(nullable = false, length = 30)
    private String status;

    @Column(name = "total_rows", nullable = false)
    private int totalRows;

    @Column(name = "success_rows", nullable = false)
    private int successRows;

    @Column(name = "error_rows", nullable = false)
    private int errorRows;

    @Column(name = "created_by")
    private String createdBy;

    @Column(name = "started_at")
    private LocalDateTime startedAt;

    @Column(name = "finished_at")
    private LocalDateTime finishedAt;

    @Column(name = "message", length = 1000)
    private String message;

    @OneToMany(mappedBy = "dataJob", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<DataJobError> errors = new ArrayList<>();

    public void addError(DataJobError error) {
        this.errors.add(error);
        error.setDataJob(this);
    }
}
