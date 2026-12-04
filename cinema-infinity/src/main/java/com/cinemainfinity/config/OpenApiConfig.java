
package com.cinemainfinity.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI cinemaInfinityOpenAPI() {

        return new OpenAPI()
                .info(new Info()
                        .title("CinemaInfinity API")
                        .description("API REST de gestion des films, utilisateurs, avis et statistiques")
                        .version("1.0.0"))

                // Configuration de l'authentification JWT
                .components(new Components()
                        .addSecuritySchemes("bearerAuth",
                                new SecurityScheme()
                                        .type(SecurityScheme.Type.HTTP)
                                        .scheme("bearer")
                                        .bearerFormat("JWT")))

                // Activation de la sécurité dans Swagger
                .addSecurityItem(
                        new SecurityRequirement().addList("bearerAuth")
                );
    }
}
