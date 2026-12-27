package io.github.smodin.taskservice;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.util.Map;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.jdbc.core.JdbcTemplate;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class TaskMigrationTest {

    @Autowired
    JdbcTemplate jdbc;

    @Test
    void newTaskGetsDefaults() {
        UUID eventId = UUID.randomUUID();

        insertTask(eventId);

        Map<String, Object> row = jdbc.queryForMap(
                "SELECT status, progress, version FROM tasks WHERE event_id = ?", eventId);
        assertThat(row)
                .containsEntry("status", "NEW")
                .containsEntry("progress", 0)
                .containsEntry("version", 0L);
    }

    @Test
    void duplicateEventIdIsRejected() {
        UUID eventId = UUID.randomUUID();
        insertTask(eventId);

        assertThatThrownBy(() -> insertTask(eventId))
                .isInstanceOf(DuplicateKeyException.class);
    }

    private void insertTask(UUID eventId) {
        jdbc.update("INSERT INTO tasks (event_id, name, duration) VALUES (?, ?, ?)",
                eventId, "test task", 1000L);
    }
}
