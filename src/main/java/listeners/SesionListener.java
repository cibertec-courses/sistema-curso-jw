package listeners;

import utils.Constantes;

import javax.servlet.ServletContext;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionAttributeListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;
import java.awt.event.ActionListener;

@WebListener
public class SesionListener implements HttpSessionListener, HttpSessionAttributeListener {
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        System.out.println("Session creada: " + se.getSession().getId());
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        System.out.println("Session destruida: " + se.getSession().getId());
    }

    @Override
    public void attributeAdded(HttpSessionBindingEvent event) {
        if (esLogin(event.getName())) {
            actualizar(event.getSession().getServletContext(), 1);
        }
    }

    @Override
    public void attributeRemoved(HttpSessionBindingEvent se) {
        if (esLogin(se.getName())) {
            actualizar(se.getSession().getServletContext(), -1);
        }
    }

    private boolean esLogin(String atributo) {
        return Constantes.SESION_USUARIO_STRING.equals(atributo) ||
                Constantes.SESION_ALUMNO.equals(atributo);
    }


    private synchronized void actualizar(ServletContext app, int valor) {
        Integer total = (Integer) app.getAttribute("usuariosConectados");
        if (total == null) {
            total = 0;
        }
        total += valor;
        app.setAttribute("usuariosConectados",total );
        System.out.println("Conectados: " + total);
    }

}
