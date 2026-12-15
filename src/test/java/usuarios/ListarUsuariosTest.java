
package usuarios;

import com.intuit.karate.junit5.Karate;

class ListarUsuariosTest {

    @Karate.Test
    Karate consultarListaUsuarios() {
        return Karate.run("listar-usuarios").relativeTo(getClass());
    }
}
