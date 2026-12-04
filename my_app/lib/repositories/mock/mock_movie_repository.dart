import '../../models/media_item.dart';
import '../../models/movie.dart';
import '../../models/tv_show.dart';
import '../movie_repository.dart';

class MockMovieRepository implements MovieRepository {
  final List<Movie> _mockMovies = [
    const Movie(
      tmdbId: 693134,
      title: 'Dune : Deuxième Partie',
      overview:
          'Paul Atreides s''unit à Chani et aux Fremen tout en préparant sa revanche contre les conspirateurs qui ont détruit sa famille. Face à un choix entre l''amour de sa vie et le destin de l''univers, il doit empêcher un avenir terrible.',
      posterPath: '/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg',
      backdropPath: '/eZ239CUp1d6OryZEBPnO2n87gMG.jpg',
      voteAverage: 8.2,
      voteCount: 4500,
      releaseDate: '2024-02-28',
      genres: ['Science-Fiction', 'Aventure'],
      runtimeMinutes: 166,
    ),
    const Movie(
      tmdbId: 27205,
      title: 'Inception',
      overview:
          'Dom Cobb est un voleur expérimenté dans l''art périlleux de l''extraction : sa spécialité consiste à s''approprier les secrets les plus précieux d''un individu, enfouis au plus profond de son subconscient pendant qu''il rêve.',
      posterPath: '/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg',
      backdropPath: '/s3TBrRGB1iav7gFOCNx3H31MoES.jpg',
      voteAverage: 8.4,
      voteCount: 35000,
      releaseDate: '2010-07-16',
      genres: ['Action', 'Science-Fiction', 'Drame'],
      runtimeMinutes: 148,
    ),
    const Movie(
      tmdbId: 157336,
      title: 'Interstellar',
      overview:
          'Alors que la Terre se meurt, un groupe d''explorateurs utilise un vortex récemment découvert pour repousser les limites humaines et partir à la conquête des distances astronomiques dans un voyage interstellaire.',
      posterPath: '/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      backdropPath: '/xJHokMbljvjADYdit5fK5VQsXEG.jpg',
      voteAverage: 8.4,
      voteCount: 33000,
      releaseDate: '2014-11-05',
      genres: ['Science-Fiction', 'Drame', 'Aventure'],
      runtimeMinutes: 169,
    ),
    const Movie(
      tmdbId: 872585,
      title: 'Oppenheimer',
      overview:
          'L''histoire du scientifique américain J. Robert Oppenheimer et de son rôle prépondérant dans le développement de la bombe atomique au cours de la Seconde Guerre mondiale avec le projet Manhattan.',
      posterPath: '/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      backdropPath: '/rLb2cwF3Pazuxaj0sRXQ037tGI1.jpg',
      voteAverage: 8.1,
      voteCount: 8200,
      releaseDate: '2023-07-19',
      genres: ['Drame', 'Histoire', 'Biographie'],
      runtimeMinutes: 180,
    ),
    const Movie(
      tmdbId: 238,
      title: 'Le Parrain',
      overview:
          'En 1945, à New York, les Corleone sont une des cinq familles de la mafia. Don Vito Corleone marie sa fille Connie. Michael, son fils préféré, de retour de la Seconde Guerre mondiale, refuse de s''engager dans le milieu familial.',
      posterPath: '/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      backdropPath: '/tmU7GeKVybMWFButWEGl2M4GeiP.jpg',
      voteAverage: 8.7,
      voteCount: 19000,
      releaseDate: '1972-03-14',
      genres: ['Drame', 'Crime'],
      runtimeMinutes: 175,
    ),
    const Movie(
      tmdbId: 129,
      title: 'Le Voyage de Chihiro',
      overview:
          'Chihiro, une fillette de dix ans, s''engage avec ses parents dans une mystérieuse forêt qui abrite une ville abandonnée. Ses parents se transforment en porcs et Chihiro doit travailler dans un étrange établissement thermal pour les dieux.',
      posterPath: '/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
      backdropPath: '/bSXfU4dwZyBA1vMmXvejdRXBvuF.jpg',
      voteAverage: 8.5,
      voteCount: 16000,
      releaseDate: '2001-07-20',
      genres: ['Animation', 'Fantastique', 'Aventure'],
      runtimeMinutes: 125,
    ),
    const Movie(
      tmdbId: 155,
      title: 'The Dark Knight : Le Chevalier Noir',
      overview:
          'Batman entreprend de démanteler les dernières organisations criminelles de Gotham avec l''aide du lieutenant Jim Gordon et du procureur Harvey Dent, mais un génie du crime nommé le Joker sème le chaos.',
      posterPath: '/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      backdropPath: '/nMKdUUepR0i5zn0y1T4CsSB5chy.jpg',
      voteAverage: 8.5,
      voteCount: 32000,
      releaseDate: '2008-07-18',
      genres: ['Action', 'Crime', 'Drame'],
      runtimeMinutes: 152,
    ),
    const Movie(
      tmdbId: 496243,
      title: 'Parasite',
      overview:
          'Toute la famille de Ki-taek est au chômage, et s''intéresse fortement au train de vie de la richissime famille Park. Un incident inattendu va bouleverser leur existence.',
      posterPath: '/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      backdropPath: '/TU9NIjwzjoKPwQHoHshkFcQUCG.jpg',
      voteAverage: 8.5,
      voteCount: 17500,
      releaseDate: '2019-05-30',
      genres: ['Thriller', 'Drame', 'Comédie'],
      runtimeMinutes: 133,
    ),
    const Movie(
      tmdbId: 19995,
      title: 'Avatar',
      overview:
          'Sur la lune luxuriante de Pandora vivent les Na''vi. Jake Sully, un ancien marine paralysé, est envoyé sur place et se retrouve déchiré entre deux mondes.',
      posterPath: '/jRXYjXNq0Cs2TcJjLkki24MLp7u.jpg',
      backdropPath: '/jRXYjXNq0Cs2TcJjLkki24MLp7u.jpg',
      voteAverage: 7.6,
      voteCount: 31000,
      releaseDate: '2009-12-16',
      genres: ['Science-Fiction', 'Action', 'Aventure'],
      runtimeMinutes: 162,
    ),
    const Movie(
      tmdbId: 98,
      title: 'Gladiator',
      overview:
          'Le général romain Maximus est trahi lorsque Commode assassine son père et s''empare du trône. Réduit en esclavage, il revient à Rome comme gladiateur pour assouvir sa vengeance.',
      posterPath: '/ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg',
      backdropPath: '/ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg',
      voteAverage: 8.2,
      voteCount: 18500,
      releaseDate: '2000-05-05',
      genres: ['Action', 'Drame', 'Aventure'],
      runtimeMinutes: 155,
    ),
    const Movie(
      tmdbId: 278,
      title: 'Les Évadés',
      overview:
          'Condamné à tort pour le meurtre de sa femme, le banquier Andy Dufresne est incarcéré à la prison de Shawshank. Grâce à son intelligence et son amitié avec Red, il garde espoir pendant des années.',
      posterPath: '/9cqNxx0GxF0bflZmeSMuL5tnGzr.jpg',
      backdropPath: '/9cqNxx0GxF0bflZmeSMuL5tnGzr.jpg',
      voteAverage: 8.7,
      voteCount: 27000,
      releaseDate: '1994-09-23',
      genres: ['Drame', 'Crime'],
      runtimeMinutes: 142,
    ),
    const Movie(
      tmdbId: 13,
      title: 'Forrest Gump',
      overview:
          'L''histoire touchante de Forrest Gump, un homme simple au cœur pur, qui traverse les grands événements de l''histoire américaine avec innocence, courage et bienveillance.',
      posterPath: '/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg',
      backdropPath: '/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg',
      voteAverage: 8.5,
      voteCount: 27500,
      releaseDate: '1994-07-06',
      genres: ['Drame', 'Comédie', 'Romance'],
      runtimeMinutes: 142,
    ),
    const Movie(
      tmdbId: 324857,
      title: 'Spider-Man : New Generation',
      overview:
          'Miles Morales, un adolescent de Brooklyn, découvre les responsabilités d''un super-héros lorsqu''un portail dimensionnel réunit plusieurs Spider-Man d''univers parallèles.',
      posterPath: '/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg',
      backdropPath: '/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg',
      voteAverage: 8.4,
      voteCount: 15500,
      releaseDate: '2018-12-12',
      genres: ['Animation', 'Action', 'Aventure'],
      runtimeMinutes: 117,
    ),
    const Movie(
      tmdbId: 8587,
      title: 'Le Roi Lion',
      overview:
          'Simba, jeune lionceau héritier de la Terre des Lions, doit surmonter la perte de son père Mufasa et trouver le courage de reprendre sa place légitime.',
      posterPath: '/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg',
      backdropPath: '/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg',
      voteAverage: 8.3,
      voteCount: 18000,
      releaseDate: '1994-06-24',
      genres: ['Animation', 'Famille', 'Drame'],
      runtimeMinutes: 89,
    ),
    const Movie(
      tmdbId: 354912,
      title: 'Coco',
      overview:
          'Passionné de musique malgré l''interdiction de sa famille, le jeune Miguel se retrouve transporté dans le monde coloré de ses ancêtres pour découvrir le secret de son histoire.',
      posterPath: '/gGEsBPAijhVUFoiNpgZXqRVWJt2.jpg',
      backdropPath: '/gGEsBPAijhVUFoiNpgZXqRVWJt2.jpg',
      voteAverage: 8.2,
      voteCount: 19200,
      releaseDate: '2017-10-27',
      genres: ['Animation', 'Famille', 'Musique'],
      runtimeMinutes: 105,
    ),
    const Movie(
      tmdbId: 2062,
      title: 'Ratatouille',
      overview:
          'Rémy est un jeune rat passionné de grande cuisine qui rêve de devenir un chef reconnu à Paris. Son alliance avec le jeune commis Linguini va bouleverser un célèbre restaurant.',
      posterPath: '/t3vaWRPSf6WjDSamIkKDs1iQWna.jpg',
      backdropPath: '/t3vaWRPSf6WjDSamIkKDs1iQWna.jpg',
      voteAverage: 7.8,
      voteCount: 16800,
      releaseDate: '2007-06-29',
      genres: ['Animation', 'Comédie', 'Famille'],
      runtimeMinutes: 111,
    ),
    const Movie(
      tmdbId: 10681,
      title: 'WALL-E',
      overview:
          'Après des siècles de solitude sur une Terre abandonnée, le petit robot nettoyeur WALL-E découvre une plante vivante et se lance dans une aventure spatiale pour l''avenir de l''humanité.',
      posterPath: '/hbhFnRzzg6ZDmm8YAmxBnQpQIPh.jpg',
      backdropPath: '/hbhFnRzzg6ZDmm8YAmxBnQpQIPh.jpg',
      voteAverage: 8.1,
      voteCount: 18700,
      releaseDate: '2008-06-27',
      genres: ['Animation', 'Science-Fiction', 'Famille'],
      runtimeMinutes: 98,
    ),
    const Movie(
      tmdbId: 862,
      title: 'Toy Story',
      overview:
          'Quand le jeune Andy quitte sa chambre, ses jouets prennent vie. L''arrivée d''un nouveau ranger de l''espace, Buzz l''Éclair, menace la place du shérif Woody.',
      posterPath: '/uXDfjJbdP4ijW5hWSBrPrlKpxab.jpg',
      backdropPath: '/uXDfjJbdP4ijW5hWSBrPrlKpxab.jpg',
      voteAverage: 8.0,
      voteCount: 18200,
      releaseDate: '1995-11-22',
      genres: ['Animation', 'Famille', 'Aventure'],
      runtimeMinutes: 81,
    ),
    const Movie(
      tmdbId: 8392,
      title: 'Mon Voisin Totoro',
      overview:
          'Deux jeunes sœurs s''installent à la campagne avec leur père pour se rapprocher de l''hôpital où séjourne leur mère, et découvrent des esprits bienveillants de la forêt.',
      posterPath: '/rtGDOeG9LzoerkDGZF9dnVeLppL.jpg',
      backdropPath: '/rtGDOeG9LzoerkDGZF9dnVeLppL.jpg',
      voteAverage: 8.1,
      voteCount: 7900,
      releaseDate: '1988-04-16',
      genres: ['Animation', 'Famille', 'Fantastique'],
      runtimeMinutes: 86,
    ),
    const Movie(
      tmdbId: 497,
      title: 'La Ligne Verte',
      overview:
          'Dans le couloir de la mort d''une prison des années 1930, le gardien Paul Edgecomb découvre que John Coffey, un détenu géant au cœur doux, possède un don miraculeux.',
      posterPath: '/velWPhVMQeQKcxggNEU8YmIo52R.jpg',
      backdropPath: '/velWPhVMQeQKcxggNEU8YmIo52R.jpg',
      voteAverage: 8.5,
      voteCount: 17300,
      releaseDate: '1999-12-10',
      genres: ['Drame', 'Fantastique', 'Crime'],
      runtimeMinutes: 189,
    ),
    const Movie(
      tmdbId: 109445,
      title: 'La Reine des Neiges',
      overview:
          'Anna part à la recherche de sa sœur Elsa, dont les pouvoirs de glace ont plongé le royaume d''Arendelle dans un hiver éternel, accompagnée de Kristoff, Sven et Olaf.',
      posterPath: '/kgwjIb2JDHRhNk13lmSxiClFjVk.jpg',
      backdropPath: '/kgwjIb2JDHRhNk13lmSxiClFjVk.jpg',
      voteAverage: 7.2,
      voteCount: 16200,
      releaseDate: '2013-11-20',
      genres: ['Animation', 'Famille', 'Aventure'],
      runtimeMinutes: 102,
    ),
    const Movie(
      tmdbId: 12,
      title: 'Le Monde de Nemo',
      overview:
          'Lorsque son fils Nemo est capturé près de la Grande Barrière de corail, Marin, un poisson-clown craintif, traverse l''océan avec Dory pour le retrouver.',
      posterPath: '/eHuGQ10FUzK1mdOY69wF5pGgEf5.jpg',
      backdropPath: '/eHuGQ10FUzK1mdOY69wF5pGgEf5.jpg',
      voteAverage: 7.8,
      voteCount: 18900,
      releaseDate: '2003-05-30',
      genres: ['Animation', 'Famille', 'Aventure'],
      runtimeMinutes: 100,
    ),
    const Movie(
      tmdbId: 301528,
      title: 'Toy Story 4',
      overview:
          'Woody, Buzz et la bande partent en road trip avec Bonnie et un nouveau jouet nommé Fourchette, entraînant Woody dans une aventure inattendue.',
      posterPath: '/w9kR8qbmQ01HwnvK4alvnQ2ca0L.jpg',
      backdropPath: '/w9kR8qbmQ01HwnvK4alvnQ2ca0L.jpg',
      voteAverage: 7.5,
      voteCount: 9600,
      releaseDate: '2019-06-19',
      genres: ['Animation', 'Famille', 'Comédie'],
      runtimeMinutes: 100,
    ),
    const Movie(
      tmdbId: 1011985,
      title: 'Kung Fu Panda 4',
      overview:
          'Po est choisi pour devenir le chef spirituel de la Vallée de la Paix et doit former un nouveau Guerrier Dragon tout en affrontant la redoutable Caméléone.',
      posterPath: '/wToO8opxkGwKgSfJ1JK8tGvkG6U.jpg',
      backdropPath: '/wToO8opxkGwKgSfJ1JK8tGvkG6U.jpg',
      voteAverage: 7.1,
      voteCount: 2800,
      releaseDate: '2024-03-02',
      genres: ['Animation', 'Action', 'Famille'],
      runtimeMinutes: 94,
    ),
    const Movie(
      tmdbId: 414906,
      title: 'The Batman',
      overview:
          'Lorsqu''un énigmatique criminel s''en prend aux figures clés de Gotham, Batman mène l''enquête dans les bas-fonds de la ville pour rétablir la justice.',
      posterPath: '/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      backdropPath: '/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      voteAverage: 7.7,
      voteCount: 10100,
      releaseDate: '2022-03-01',
      genres: ['Action', 'Crime', 'Mystère'],
      runtimeMinutes: 176,
    ),
    const Movie(
      tmdbId: 361743,
      title: 'Top Gun : Maverick',
      overview:
          'Après plus de trente ans de service, Pete "Maverick" Mitchell entraîne une nouvelle génération de pilotes d''élite pour une mission périlleuse.',
      posterPath: '/62HCnUTziyWcpDaBO2i1DX17ljH.jpg',
      backdropPath: '/62HCnUTziyWcpDaBO2i1DX17ljH.jpg',
      voteAverage: 8.2,
      voteCount: 9100,
      releaseDate: '2022-05-24',
      genres: ['Action', 'Drame'],
      runtimeMinutes: 131,
    ),
    const Movie(
      tmdbId: 120,
      title: 'Le Seigneur des Anneaux : La Communauté de l''Anneau',
      overview:
          'Un jeune hobbit nommé Frodon hérite d''un anneau magique maléfique et forme une communauté avec des alliés pour le détruire dans les flammes du Mordor.',
      posterPath: '/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg',
      backdropPath: '/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg',
      voteAverage: 8.4,
      voteCount: 25000,
      releaseDate: '2001-12-18',
      genres: ['Aventure', 'Fantastique', 'Action'],
      runtimeMinutes: 178,
    ),
    const Movie(
      tmdbId: 122,
      title: 'Le Seigneur des Anneaux : Le Retour du Roi',
      overview:
          'Alors que la bataille finale pour la Terre du Milieu s''engage, Frodon et Sam poursuivent leur périlleuse ascension vers la Montagne du Destin.',
      posterPath: '/rCzpDGLbOoPwLjy3OAm5NUPOTrC.jpg',
      backdropPath: '/rCzpDGLbOoPwLjy3OAm5NUPOTrC.jpg',
      voteAverage: 8.5,
      voteCount: 24000,
      releaseDate: '2003-12-01',
      genres: ['Aventure', 'Fantastique', 'Action'],
      runtimeMinutes: 201,
    ),
    const Movie(
      tmdbId: 1022789,
      title: 'Vice-Versa 2',
      overview:
          'Alors que Riley entre dans l''adolescence, le Quartier Cérébral subit une soudaine rénovation pour accueillir de nouvelles émotions comme Anxiété, Envie et Embarras.',
      posterPath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
      backdropPath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
      voteAverage: 7.7,
      voteCount: 5200,
      releaseDate: '2024-06-14',
      genres: ['Animation', 'Famille', 'Comédie'],
      runtimeMinutes: 97,
    ),
    const Movie(
      tmdbId: 1184918,
      title: 'Le Robot Sauvage',
      overview:
          'Après un naufrage, le robot intelligent Roz échoue sur une île inhabitée. Il doit apprendre à s''adapter, nouer des liens avec les animaux et élever un oison orphelin.',
      posterPath: '/wTnV3PCVW5O92JMrFvvrRcV39RU.jpg',
      backdropPath: '/wTnV3PCVW5O92JMrFvvrRcV39RU.jpg',
      voteAverage: 8.5,
      voteCount: 4100,
      releaseDate: '2024-09-12',
      genres: ['Animation', 'Science-Fiction', 'Famille'],
      runtimeMinutes: 102,
    ),
    const Movie(
      tmdbId: 1241982,
      title: 'Vaiana 2',
      overview:
          'Après avoir reçu un appel inattendu de ses ancêtres navigateurs, Vaiana repart vers les mers lointaines de l''Océanie pour une nouvelle aventure avec Maui.',
      posterPath: '/aLVkiINlIeCkcZIzb7XHzPYgO6L.jpg',
      backdropPath: '/aLVkiINlIeCkcZIzb7XHzPYgO6L.jpg',
      voteAverage: 7.1,
      voteCount: 2200,
      releaseDate: '2024-11-27',
      genres: ['Animation', 'Aventure', 'Famille'],
      runtimeMinutes: 100,
    ),
    const Movie(
      tmdbId: 762509,
      title: 'Mufasa : Le Roi Lion',
      overview:
          'Rafiki raconte à la jeune Kiara l''histoire de son grand-père Mufasa : un lionceau orphelin qui, grâce à sa rencontre avec Taka et son courage, deviendra un roi légendaire.',
      posterPath: '/jbOSUAWMGzGL1L4EaUF8K6zYFo7.jpg',
      backdropPath: '/jbOSUAWMGzGL1L4EaUF8K6zYFo7.jpg',
      voteAverage: 7.4,
      voteCount: 1900,
      releaseDate: '2024-12-18',
      genres: ['Animation', 'Aventure', 'Famille'],
      runtimeMinutes: 118,
    ),
    const Movie(
      tmdbId: 939243,
      title: 'Sonic 3, le film',
      overview:
          'Sonic, Knuckles et Tails s''allient pour affronter Shadow, un nouvel adversaire mystérieux doté de pouvoirs inédits, afin de protéger la planète.',
      posterPath: '/d8Ryb8AunYAuycVKDp5HpdWPKgC.jpg',
      backdropPath: '/d8Ryb8AunYAuycVKDp5HpdWPKgC.jpg',
      voteAverage: 7.7,
      voteCount: 2600,
      releaseDate: '2024-12-19',
      genres: ['Action', 'Aventure', 'Famille'],
      runtimeMinutes: 110,
    ),
    const Movie(
      tmdbId: 552524,
      title: 'Lilo & Stitch',
      overview:
          'L''histoire touchante et pleine d''humour d''une jeune fille hawaïenne solitaire et d''un petit extraterrestre fugitif qui l''aide à ressouder sa famille.',
      posterPath: '/yJv08S3NuLh6rpQWZRc6TxZXrqX.jpg',
      backdropPath: '/yJv08S3NuLh6rpQWZRc6TxZXrqX.jpg',
      voteAverage: 7.6,
      voteCount: 1800,
      releaseDate: '2025-05-23',
      genres: ['Famille', 'Comédie', 'Science-Fiction'],
      runtimeMinutes: 108,
    ),
    const Movie(
      tmdbId: 1087192,
      title: 'Dragons',
      overview:
          'Sur l''île de Beurk, le jeune Viking Harold défie la tradition en se liant d''amitié avec Krokmou, un redoutable dragon Furie Nocturne.',
      posterPath: '/8J6UlIFcU7eZfq9iCLbgc8Auklg.jpg',
      backdropPath: '/8J6UlIFcU7eZfq9iCLbgc8Auklg.jpg',
      voteAverage: 8.0,
      voteCount: 1500,
      releaseDate: '2025-06-13',
      genres: ['Action', 'Aventure', 'Famille'],
      runtimeMinutes: 125,
    ),
    const Movie(
      tmdbId: 1061474,
      title: 'Superman',
      overview:
          'Clark Kent tente de concilier son héritage kryptonien et son éducation humaine dans un monde guidé par la vérité, la justice et l''espoir.',
      posterPath: '/ombsmhYUqR4qqOLOxAyr5V8hbyv.jpg',
      backdropPath: '/ombsmhYUqR4qqOLOxAyr5V8hbyv.jpg',
      voteAverage: 7.8,
      voteCount: 2100,
      releaseDate: '2025-07-11',
      genres: ['Action', 'Aventure', 'Science-Fiction'],
      runtimeMinutes: 129,
    ),
    const Movie(
      tmdbId: 1084222,
      title: 'Toy Story 5',
      overview:
          'Woody, Buzz et leurs amis font face à un tout nouveau défi lorsque les jouets classiques doivent rivaliser avec l''arrivée des écrans et tablettes.',
      posterPath: '/u36L4VEFTRIw11eK3xw8zjT0blT.jpg',
      backdropPath: '/u36L4VEFTRIw11eK3xw8zjT0blT.jpg',
      voteAverage: 7.9,
      voteCount: 900,
      releaseDate: '2026-06-19',
      genres: ['Animation', 'Famille', 'Comédie'],
      runtimeMinutes: 100,
    ),
  ];

  final List<TvShow> _mockTvShows = [
    const TvShow(
      tmdbId: 94605,
      title: 'Arcane',
      overview:
          'Au milieu du conflit entre les cités jumelles de Piltover et de Zaun, deux sœurs se battent dans les camps opposés d''une guerre entre des technologies magiques et des convictions incompatibles.',
      posterPath: '/pTLCakNJsuKnHTQKPcgOUT8wpLr.jpg',
      backdropPath: '/5cvnxEHT3e39DvT6ARw4GNCFrB0.jpg',
      voteAverage: 8.7,
      voteCount: 4200,
      releaseDate: '2021-11-06',
      genres: ['Animation', 'Science-Fiction', 'Action'],
      numberOfSeasons: 2,
      numberOfEpisodes: 18,
    ),
    const TvShow(
      tmdbId: 1396,
      title: 'Breaking Bad',
      overview:
          'Walter White, professeur de chimie de lycée, apprend qu''il est atteint d''un cancer du poumon en phase terminale. Afin d''assurer l''avenir financier de sa famille, il s''associe avec l''un de ses anciens élèves pour fabriquer et vendre de la méthamphétamine.',
      posterPath: '/ztkUQFLlC19CCMYHW9o1zWhJRNq.jpg',
      backdropPath: '/tsRy63Mu5cu8etL1X7ZLyf7UP1M.jpg',
      voteAverage: 8.9,
      voteCount: 14000,
      releaseDate: '2008-01-20',
      genres: ['Drame', 'Crime'],
      numberOfSeasons: 5,
      numberOfEpisodes: 62,
    ),
    const TvShow(
      tmdbId: 66732,
      title: 'Stranger Things',
      overview:
          'À Hawkins dans l''Indiana en 1983, la disparition mystérieuse d''un jeune garçon dévoile une série de secrets d''État, d''expériences surnaturelles effrayantes et une fillette aux capacités télékinésiques.',
      posterPath: '/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
      backdropPath: '/56v2KjBlU4XaOv9rVYEQypROD7P.jpg',
      voteAverage: 8.6,
      voteCount: 17000,
      releaseDate: '2016-07-15',
      genres: ['Science-Fiction', 'Fantastique', 'Mystère'],
      numberOfSeasons: 4,
      numberOfEpisodes: 34,
    ),
    const TvShow(
      tmdbId: 100088,
      title: 'The Last of Us',
      overview:
          'Vingt ans après la destruction de la civilisation moderne, Joel, un survivant endurci, est engagé pour faire sortir Ellie, 14 ans, d''une zone de quarantaine oppressante. Ce qui commence comme un petit boulot devient vite un voyage déchirant à travers les États-Unis.',
      posterPath: '/dmo6TYuuJgaYinXBPjrgG9mB5od.jpg',
      backdropPath: '/uDgy6hyPd82kOHh6I95FLtLnj6p.jpg',
      voteAverage: 8.6,
      voteCount: 5100,
      releaseDate: '2023-01-15',
      genres: ['Drame', 'Action', 'Aventure'],
      numberOfSeasons: 1,
      numberOfEpisodes: 9,
    ),
    const TvShow(
      tmdbId: 1399,
      title: 'Game of Thrones',
      overview:
          'Sept familles nobles luttent pour le contrôle des terres mythiques de Westeros, tandis qu''un ennemi oublié depuis des millénaires refait surface dans le Grand Nord.',
      posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
      backdropPath: '/2OMB0ynKlyIenMJWI2Dy9IWT4c.jpg',
      voteAverage: 8.4,
      voteCount: 22000,
      releaseDate: '2011-04-17',
      genres: ['Fantastique', 'Drame', 'Action'],
      numberOfSeasons: 8,
      numberOfEpisodes: 73,
    ),
    const TvShow(
      tmdbId: 93405,
      title: 'Squid Game',
      overview:
          'Des centaines de joueurs à court d''argent acceptent une invitation étrange à participer à des jeux d''enfants. À la clé : une somme colossale, mais l''enjeu est mortel.',
      posterPath: '/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
      backdropPath: '/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
      voteAverage: 7.8,
      voteCount: 14000,
      releaseDate: '2021-09-17',
      genres: ['Thriller', 'Drame', 'Action'],
      numberOfSeasons: 2,
      numberOfEpisodes: 16,
    ),
    const TvShow(
      tmdbId: 70523,
      title: 'Dark',
      overview:
          'La disparition de deux enfants dans une petite ville allemande dévoile les doubles vies et les relations brisées de quatre familles sur trois générations.',
      posterPath: '/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
      backdropPath: '/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
      voteAverage: 8.4,
      voteCount: 6500,
      releaseDate: '2017-12-01',
      genres: ['Science-Fiction', 'Mystère', 'Drame'],
      numberOfSeasons: 3,
      numberOfEpisodes: 26,
    ),
    const TvShow(
      tmdbId: 60574,
      title: 'Peaky Blinders',
      overview:
          'À Birmingham en 1919, la famille Shelby dirige un redoutable gang surnommé les Peaky Blinders, mené par l''ambitieux Tommy Shelby.',
      posterPath: '/vUUqzWa2LnHIVqkaKVlVGkVcZIW.jpg',
      backdropPath: '/vUUqzWa2LnHIVqkaKVlVGkVcZIW.jpg',
      voteAverage: 8.5,
      voteCount: 9800,
      releaseDate: '2013-09-12',
      genres: ['Crime', 'Drame'],
      numberOfSeasons: 6,
      numberOfEpisodes: 36,
    ),
    const TvShow(
      tmdbId: 19885,
      title: 'Sherlock',
      overview:
          'Adaptation moderne des aventures du célèbre détective Sherlock Holmes et du docteur John Watson résolvant des énigmes complexes dans le Londres d''aujourd''hui.',
      posterPath: '/7WTsnHkbA0FaG6R9twfFde0I9hl.jpg',
      backdropPath: '/7WTsnHkbA0FaG6R9twfFde0I9hl.jpg',
      voteAverage: 8.5,
      voteCount: 5400,
      releaseDate: '2010-07-25',
      genres: ['Mystère', 'Crime', 'Drame'],
      numberOfSeasons: 4,
      numberOfEpisodes: 13,
    ),
    const TvShow(
      tmdbId: 82856,
      title: 'The Mandalorian',
      overview:
          'Aux confins de la galaxie, un chasseur de primes solitaire prend sous son aile un mystérieux enfant sensible à la Force et devient son protecteur.',
      posterPath: '/eU1i6eHXlzMOlEq0ku1Rzq7Y4wA.jpg',
      backdropPath: '/eU1i6eHXlzMOlEq0ku1Rzq7Y4wA.jpg',
      voteAverage: 8.4,
      voteCount: 10000,
      releaseDate: '2019-11-12',
      genres: ['Science-Fiction', 'Action', 'Aventure'],
      numberOfSeasons: 3,
      numberOfEpisodes: 24,
    ),
    const TvShow(
      tmdbId: 96677,
      title: 'Lupin',
      overview:
          'Inspiré par les aventures d''Arsène Lupin, le gentleman cambrioleur Assane Diop cherche à venger son père d''une injustice commise par une riche famille.',
      posterPath: '/sgxawbFB5Vi5OkPWQLNfl3dvkNJ.jpg',
      backdropPath: '/sgxawbFB5Vi5OkPWQLNfl3dvkNJ.jpg',
      voteAverage: 7.8,
      voteCount: 2400,
      releaseDate: '2021-01-08',
      genres: ['Crime', 'Mystère', 'Drame'],
      numberOfSeasons: 3,
      numberOfEpisodes: 17,
    ),
    const TvShow(
      tmdbId: 119051,
      title: 'Mercredi',
      overview:
          'Brillante, sarcastique et un peu en marge, Mercredi Addams enquête sur une série de mystères étranges tout en s''adaptant à sa nouvelle académie Nevermore.',
      posterPath: '/9PFonBhy4cQy7Jz20NpMygczOkv.jpg',
      backdropPath: '/9PFonBhy4cQy7Jz20NpMygczOkv.jpg',
      voteAverage: 8.4,
      voteCount: 8600,
      releaseDate: '2022-11-23',
      genres: ['Mystère', 'Fantastique', 'Comédie'],
      numberOfSeasons: 2,
      numberOfEpisodes: 16,
    ),
    const TvShow(
      tmdbId: 2288,
      title: 'Prison Break',
      overview:
          'Convaincu de l''innocence de son frère condamné à mort, l''ingénieur Michael Scofield élabore un plan brillant pour le faire évader de l''intérieur.',
      posterPath: '/5E1BhkCgjLBlqx557Z5yzcN0i88.jpg',
      backdropPath: '/5E1BhkCgjLBlqx557Z5yzcN0i88.jpg',
      voteAverage: 8.1,
      voteCount: 5200,
      releaseDate: '2005-08-29',
      genres: ['Action', 'Crime', 'Drame'],
      numberOfSeasons: 5,
      numberOfEpisodes: 90,
    ),
    const TvShow(
      tmdbId: 215720,
      title: 'Avatar : Le Dernier Maître de l''Air',
      overview:
          'Aang, un jeune Maître de l''Air, doit apprendre à maîtriser les quatre éléments pour rétablir l''équilibre entre les nations et sauver le monde.',
      posterPath: '/cC8yfhXzxY0XBoKMovY5VABG3sq.jpg',
      backdropPath: '/cC8yfhXzxY0XBoKMovY5VABG3sq.jpg',
      voteAverage: 7.8,
      voteCount: 1300,
      releaseDate: '2024-02-22',
      genres: ['Action', 'Aventure', 'Fantastique'],
      numberOfSeasons: 2,
      numberOfEpisodes: 16,
    ),
  ];

  @override
  Future<List<MediaItem>> getTrendingMedia() async {
    return [
      _mockMovies[0],
      _mockMovies[28], // Vice-Versa 2 (2024)
      _mockMovies[29], // Le Robot Sauvage (2024)
      _mockMovies[33], // Lilo & Stitch (2025)
      _mockMovies[34], // Dragons (2025)
      _mockMovies[35], // Superman (2025)
      _mockMovies[36], // Toy Story 5 (2026)
      _mockTvShows[13], // Avatar : Le Dernier Maître de l'Air (2024)
      _mockTvShows[0],
      _mockMovies[10],
    ];
  }

  @override
  Future<List<Movie>> getPopularMovies() async {
    return List.from(_mockMovies);
  }

  @override
  Future<List<TvShow>> getPopularTvShows() async {
    return List.from(_mockTvShows);
  }

  @override
  Future<List<Movie>> getTopRatedMovies() async {
    final sorted = List<Movie>.from(_mockMovies)
      ..sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
    return sorted;
  }

  @override
  Future<List<MediaItem>> search(String query, {String? mediaType}) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];

    final List<MediaItem> all = [..._mockMovies, ..._mockTvShows];
    return all.where((item) {
      final matchesQuery = item.title.toLowerCase().contains(q) ||
          (item.overview != null && item.overview!.toLowerCase().contains(q)) ||
          item.genres.any((g) => g.toLowerCase().contains(q));

      if (mediaType == null || mediaType.isEmpty || mediaType == 'all') {
        return matchesQuery;
      }
      return matchesQuery && item.mediaType == mediaType;
    }).toList();
  }

  @override
  Future<MediaItem> getDetails(int tmdbId, String mediaType) async {
    if (mediaType == 'movie') {
      final found = _mockMovies.where((m) => m.tmdbId == tmdbId).toList();
      if (found.isNotEmpty) return found.first;
    } else {
      final found = _mockTvShows.where((s) => s.tmdbId == tmdbId).toList();
      if (found.isNotEmpty) return found.first;
    }
    return _mockMovies.first;
  }
}
