package com.hospital.web;

import com.hospital.web.auth.LoginServlet;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.Set;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import javax.servlet.annotation.WebServlet;
import org.junit.Test;
import static org.junit.Assert.*;

public class ServletRoutesTest {
    @Test
    public void movedControllersPreserveEveryPublicRouteWithoutDuplicates() throws Exception {
        Set<String> expected;
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(
                getClass().getResourceAsStream("/http-routes.txt"), StandardCharsets.UTF_8))) {
            expected = reader.lines().collect(Collectors.toSet());
        }
        Path classes = Paths.get(LoginServlet.class.getProtectionDomain().getCodeSource().getLocation().toURI());
        Set<String> actual = new HashSet<>();
        try (Stream<Path> files = Files.walk(classes.resolve("com/hospital/web"))) {
            for (Path file : files.filter(path -> path.toString().endsWith(".class")).collect(Collectors.toList())) {
                String name = classes.relativize(file).toString().replace('\\', '.').replace('/', '.');
                Class<?> type = Class.forName(name.substring(0, name.length() - 6), false, getClass().getClassLoader());
                WebServlet servlet = type.getAnnotation(WebServlet.class);
                if (servlet == null) { continue; }
                for (String route : servlet.value()) { assertTrue("Duplicate route: " + route, actual.add(route)); }
                for (String route : servlet.urlPatterns()) { assertTrue("Duplicate route: " + route, actual.add(route)); }
            }
        }
        assertEquals(expected, actual);
    }
}
