
package usuarios;

import io.karatelabs.core.Runner;
import io.karatelabs.core.SuiteResult;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertTrue;

class UsuariosTest {

    @Test
    void consultarUsuarios() {

        SuiteResult resultado = Runner
                .path("src/test/java/usuarios/usuarios.feature")
                .parallel(1);

        assertTrue(resultado.isPassed(),
                "La prueba de usuarios fallo");
    }
}
