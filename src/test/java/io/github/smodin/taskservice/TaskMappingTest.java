package io.github.smodin.taskservice;

import static org.assertj.core.api.Assertions.assertThat;

import io.github.smodin.taskservice.domain.Task;
import io.github.smodin.taskservice.domain.TaskStatus;
import jakarta.persistence.EntityManager;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.annotation.Transactional;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
@Transactional
class TaskMappingTest {

    @Autowired
    EntityManager entityManager;

    @Autowired
    JdbcTemplate jdbc;

    @Test
    void savedTaskIsReadBack() {
        UUID eventId = UUID.randomUUID();
        Task saved = new Task(eventId, "test task", 1000L);

        entityManager.persist(saved);
        entityManager.flush();
        entityManager.clear();

        Task found = entityManager.find(Task.class, saved.getId());
        assertThat(found).isNotSameAs(saved);
        assertThat(found.getEventId()).isEqualTo(eventId);
        assertThat(found.getName()).isEqualTo("test task");
        assertThat(found.getDuration()).isEqualTo(1000L);
        assertThat(found.getStatus()).isEqualTo(TaskStatus.NEW);
        assertThat(found.getProgress()).isZero();
        assertThat(found.getVersion()).isZero();
        assertThat(found.getCreatedAt()).isNotNull();
        assertThat(found.getStartedAt()).isNull();
        assertThat(found.getFinishedAt()).isNull();
    }

    @Test
    void statusIsStoredAsText() {
        Task task = new Task(UUID.randomUUID(), "test task", 1000L);

        entityManager.persist(task);
        entityManager.flush();

        String status = jdbc.queryForObject(
                "SELECT status FROM tasks WHERE id = ?", String.class, task.getId());
        assertThat(status).isEqualTo("NEW");
    }
}
