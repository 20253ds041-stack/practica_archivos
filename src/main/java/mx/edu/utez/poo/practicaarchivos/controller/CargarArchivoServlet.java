package mx.edu.utez.poo.practicaarchivos.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;

@WebServlet("/CargarArchivoServlet")
@MultipartConfig( //servira para decirle al servlet que acepte a los archivos que subamos
        fileSizeThreshold = 1024 * 1024 * 1, // 1 MB (memoria RAM intermedia)
        maxFileSize = 1024 * 1024 * 2,      // 2 MB (límite por archivo)
        maxRequestSize = 1024 * 1024 * 5    // 5 MB (límite total del formulario)
)
public class CargarArchivoServlet extends HttpServlet{
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("WEB-INF/subida.jsp").forward(req,resp);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession sesion = request.getSession();

        // 1. Extraemos el archivo utilizando el nombre asignado en el input del HTML
        Part filePart = request.getPart("fileDocumento"); // no usamos parameter porque se trata de archivos

        // Validar que se haya seleccionado un archivo válido
        if (filePart == null || filePart.getSubmittedFileName() == null || filePart.getSubmittedFileName().isEmpty()) {
            notificarError("Debes seleccionar un archivo obligatorio.", request, response);
            return;
        }
        String nombreOriginal = filePart.getSubmittedFileName();
        // 2. Extraer la extensión del archivo (convertida a minúsculas)
        String extension = "";
        int i = nombreOriginal.lastIndexOf('.');
        if (i > 0) {
            extension = nombreOriginal.substring(i + 1).toLowerCase();
        }

        // 3. Validar lista blanca de extensiones permitidas
        if (!extension.equals("jpg") && !extension.equals("jpeg") && !extension.equals("png")) {
            notificarError("Error: Solo se permiten archivos de imagen (.jpg, .jpeg, .png)", request, response);
            return;
        }
        // 4. Validar que el archivo no supere los 2 MB (2,097,152 bytes)
        long maxBytes = 2 * 1024 * 1024;
        if (filePart.getSize() > maxBytes) {
            notificarError("Error: El archivo supera el tamaño máximo de 2 MB.", request, response);
            return;
        }
        // 5. Obtener la ruta absoluta de la carpeta 'uploads' dentro del servidor
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);

        // Crear la carpeta si no existe físicamente en el servidor
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        // 6. Escribir el archivo en el disco
        String filePath = uploadPath + File.separator + nombreOriginal;
        filePart.write(filePath);

        request.setAttribute("exito", true);
        request.setAttribute("mensaje", "¡Archivo subido exitosamente!");

        // Enviamos el nombre del archivo guardado a la vista
        request.setAttribute("nombreArchivo", nombreOriginal);
        sesion.setAttribute("usuario", "Mariam Garcia");
        request.getRequestDispatcher("WEB-INF/subida.jsp").forward(request, response);
    }

    private void notificarError(String mensaje, HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("exito", false);
        request.setAttribute("mensaje", mensaje);
        request.getRequestDispatcher("WEB-INF/subida.jsp").forward(request, response);
    }

}
