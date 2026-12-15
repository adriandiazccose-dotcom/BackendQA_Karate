
package usuarios;

import io.karatelabs.core.Runner;
import io.karatelabs.core.SuiteResult;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertTrue;

class RegistrarUsuarioTest {

    @Test
    void registrarUsuario() {

        SuiteResult resultado = Runner
                .path("src/test/java/usuarios/registrar-usuario.feature")
                .parallel(1);

        assertTrue(resultado.isPassed(),
                "La prueba de registro de usuario fallo");
    }
}
