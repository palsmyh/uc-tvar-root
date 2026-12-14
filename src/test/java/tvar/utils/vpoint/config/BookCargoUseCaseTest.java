package tvar.utils.vpoint.config;

import org.junit.BeforeClass;
import org.junit.Test;
import org.slf4j.LoggerFactory;
import tvar.utils.vpoint.base.Tvar;

import java.io.File;
import java.nio.file.Paths;
import java.util.List;

public class BookCargoUseCaseTest {
    private static final org.slf4j.Logger log = LoggerFactory.getLogger(BookCargoUseCaseTest.class);
    private static String tvarDirectory;

    private static final String bookCargoRoot = "./src/test/resources/tvarRoot/bookCargo";

    private static String bookArgs = projectFile("bookArgs", "BookingController.book", "bookArgs-project.xml");
    private static String loginProjectFile = projectFile("login", "CargoSecurityAdapter.getSecurityContextAuthentication", "login-project.xml");
    private static String loginProjectFile2 = projectFile("login", "CargoSecurityAdapter.getSecurityContextAuthentication", "login-project2.xml");
    private static String loginProjectFile3 = projectFile("login", "CargoSecurityAdapter.getSecurityContextAuthentication", "login-project3.xml");

    private static String getCargoProject = projectFile("getCargo", "DbPersistenceGateway.getCargoFromTrackingId", "getCargo-project.xml");
    private static String getCargoProject2 = projectFile("getCargo", "DbPersistenceGateway.getCargoFromTrackingId", "getCargo-project2.xml");

    private static String getCargoArgs = projectFile("getCargoArgs", "DbPersistenceGateway.getCargoFromTrackingId.args", "getCargoArgs-project.xml");
    private static String getCargoArgs2 = projectFile("getCargoArgs", "DbPersistenceGateway.getCargoFromTrackingId.args", "getCargoArgs-project2.xml");

    private static String allLocationsProject = projectFile("allLocations", "DbPersistenceGateway.allLocations", "AllLocations-project.xml");

    private static String allCargoes = projectFile("allCargoes", "DbPersistenceGateway.allCargoes", "allCargoes-project.xml");

    private static String saveCargo = projectFile("saveCargo", "DbPersistenceGateway.saveCargo", "saveCargo-project.xml");
    private static String saveCargoArgs = projectFile("saveCargoArgs", "DbPersistenceGateway.saveCargo.args", "saveCargoArgs-project.xml");
    private static String saveCargoArgs2 = projectFile("saveCargoArgs2", "DbPersistenceGateway.saveCargo.args", "saveCargoArgs2-project.xml");

    private static String assignRouteSaveCargoArgs = projectFile("AssignRouteUseCase", "DbPersistenceGateway.saveCargo.args", "AssignRouteUseCase.saveCargoArgs-project.xml");
    private static String selectItineraryArgs = projectFile("selectItineraryArgs", "ExternalRoutingService.fetchRoutesForSpecification.args", "selectItineraryArgs-project.xml");
    private static String selectItinerary = projectFile("selectItinerary", "ExternalRoutingService.fetchRoutesForSpecification", "selectItinerary-project.xml");

    private static String nextTrackingId = projectFile("nextTrackingId", "DbPersistenceGateway.nextTrackingId", "nextTrackingId-project.xml");

    private static String projectFile(String useCase, String variationPoint, String fileName) {
        return String.join("/", bookCargoRoot, useCase, variationPoint, fileName)
                .replace("/", File.separator);
    }

    private static List<String> allProjects = List.of(

            loginProjectFile,
            loginProjectFile2, loginProjectFile3,
            allCargoes,
            allLocationsProject,
            bookArgs,
            nextTrackingId,
            getCargoProject,
            getCargoProject2,
            getCargoArgs,
            getCargoArgs2,
            saveCargo,
            saveCargoArgs,
            saveCargoArgs2,
            selectItinerary,
            selectItineraryArgs
    );

    // assignRouteSaveCargoArgs,
    private final String generatingTvarProject = "Generating TVAR testdata for project file : {} ";

    private void logProject(String projectFile) {
        log.info(generatingTvarProject, projectFile);
    }

    @BeforeClass
    public static void setUpBeforeClass() throws Exception {
        tvarDirectory = Paths.get(".").toAbsolutePath().normalize().toString();
        System.getProperties().put("TVAR_HOME", tvarDirectory);
    }

    @Test
    public void main_whenAllProjectsCalled_then_expect_variationsInTargetScenarios() throws Exception {
        log.info("Generating testdata for all projects");
        for (String projectFile : allProjects) {
            log.info("Processing projectFile : {}", projectFile);
            String args[] = {"-f", projectFile, "-v"};
            Tvar.main(args);
        }
    }
}