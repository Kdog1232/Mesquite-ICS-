begin;

-- The class code is a grade for single classes and a section for split grades.
create table public.teacher_classes (
  teacher_id uuid not null references auth.users(id) on delete cascade,
  class_code text not null check (class_code in ('PK', 'K', '1', '2', '3A', '3B', '4', '5A', '5B', '6A', '6B', '7A', '7B', '8A', '8B', '9', '10', '11', '12')),
  primary key (teacher_id, class_code)
);

create table public.class_roster (
  id text primary key default gen_random_uuid()::text,
  name text not null check (name = btrim(name) and char_length(name) between 1 and 120),
  class_code text not null check (class_code in ('PK', 'K', '1', '2', '3A', '3B', '4', '5A', '5B', '6A', '6B', '7A', '7B', '8A', '8B', '9', '10', '11', '12'))
);

alter table public.teacher_classes enable row level security;
alter table public.class_roster enable row level security;
revoke all on public.teacher_classes, public.class_roster from public, anon, authenticated;
grant select on public.teacher_classes, public.class_roster to authenticated;
grant insert (name, class_code) on public.class_roster to authenticated;

create policy teacher_reads_own_classes on public.teacher_classes for select to authenticated
  using (teacher_id = (select auth.uid()));
create policy staff_read_roster on public.class_roster for select to authenticated
  using (true);
create policy teacher_adds_to_own_class on public.class_roster for insert to authenticated
  with check (exists (
    select 1 from public.teacher_classes
    where teacher_id = (select auth.uid()) and class_code = class_roster.class_code
  ));

-- Preserve every existing student ID so live status and history stay linked.
insert into public.class_roster (id, name, class_code) values
  ('k-amari-dowdy', 'Amari Dowdy', 'K'),
  ('k-kaiden-lee', 'Kaiden Lee', 'K'),
  ('k-dariel-torres', 'Dariel Torres', 'K'),
  ('k-thiago-vargas-aguilera', 'Thiago Vargas Aguilera', 'K'),
  ('k-eliana-zamora', 'Eliana Zamora', 'K'),
  ('k-catalina-prince', 'Catalina Prince', 'K'),
  ('k-leila-nunez', 'Leila Nunez', 'K'),
  ('k-leon-ortega', 'Leon Ortega', 'K'),
  ('k-antoine-carter', 'Antoine Carter', 'K'),
  ('k-ivan-avina-gonzalez', 'Ivan Avina-Gonzalez', 'K'),
  ('k-maddysyn-alvarenga', 'Maddysyn Alvarenga', 'K'),
  ('k-leilani-delarosa-mendoza', 'Leilani DeLaRosa-Mendoza', 'K'),
  ('k-kiarybel-velazquez-alvarenga', 'Kiarybel Velazquez-Alvarenga', 'K'),
  ('k-valeria-coria', 'Valeria Coria', 'K'),
  ('k-sebastian-eke', 'Sebastian Eke', 'K'),
  ('k-harlee-hamilton', 'Harlee Hamilton', 'K'),
  ('k-maraiya-colbert', 'Ma''raiya Colbert', 'K'),
  ('k-mateo-aguilar-aviles', 'Mateo Aguilar-Aviles', 'K'),
  ('k-iyana-darden', 'Iyana Darden', 'K'),
  ('k-zoey-grihalba', 'Zoey Grihalba', 'K'),
  ('k-kaziah-haley', 'Kaziah Haley', 'K'),
  ('k-haidyn-valentine', 'Haidyn Valentine', 'K'),
  ('1-sol-aviles', 'Sol Aviles', '1'),
  ('1-bella-bertram', 'Bella Bertram', '1'),
  ('1-dylan-castillo', 'Dylan Castillo', '1'),
  ('1-eliya-chance', 'Eliya Chance', '1'),
  ('1-lucas-de-la-cruz', 'Lucas De La Cruz', '1'),
  ('1-benjamin-frias', 'Benjamin Frias', '1'),
  ('1-ariana-galindo', 'Ariana Galindo', '1'),
  ('1-aylani-gomez', 'Aylani Gomez', '1'),
  ('1-sarah-jackson', 'Sarah Jackson', '1'),
  ('1-karim-quezada-lopez', 'Karim Quezada Lopez', '1'),
  ('1-mariana-quintero', 'Mariana Quintero', '1'),
  ('1-alejandro-revimar', 'Alejandro Revimar', '1'),
  ('1-nevaeh-rion', 'Nevaeh Rion', '1'),
  ('1-carlos-rios', 'Carlos Rios', '1'),
  ('1-pia-williamson', 'Pia Williamson', '1'),
  ('1-santiago-zepeda-duran', 'Santiago Zepeda Duran', '1'),
  ('1-ulices-molina', 'Ulices Molina', '1'),
  ('1-emilio-arano', 'Emilio Arano', '1'),
  ('1-isabella-espinosa-sanchez', 'Isabella Espinosa-Sanchez', '1'),
  ('1-zoe-hamilton', 'Zoe Hamilton', '1'),
  ('1-leandro-alanis', 'Leandro Alanis', '1'),
  ('1-rey-gomez', 'Rey Gomez', '1'),
  ('1-zakhai-mantey', 'Zakhai Mantey', '1'),
  ('1-jordyn-tyson', 'Jordyn Tyson', '1'),
  ('2-ameera-carter', 'Ameera Carter', '2'),
  ('2-armoni-dowdy', 'Armoni Dowdy', '2'),
  ('2-eliceo-gonon', 'Eliceo Gonon', '2'),
  ('2-josue-gonon', 'Josue Gonon', '2'),
  ('2-aiden-gutierrez', 'Aiden Gutierrez', '2'),
  ('2-emiliano-gutierrez', 'Emiliano Gutierrez', '2'),
  ('2-juliet-hernandez', 'Juliet Hernandez', '2'),
  ('2-lea-hernandez-alvarenga', 'Lea Hernandez Alvarenga', '2'),
  ('2-neil-joseph', 'Neil Joseph', '2'),
  ('2-betsabel-lara-sosa', 'Betsabel Lara Sosa', '2'),
  ('2-khynlee-martin', 'Khynlee Martin', '2'),
  ('2-jossiah-mccullough', 'Jossiah Mccullough', '2'),
  ('2-joshua-mendoza', 'Joshua Mendoza', '2'),
  ('2-andru-zaid-mondragon-trujillo', 'Andru Zaid Mondragon Trujillo', '2'),
  ('2-gael-romero-morales', 'Gael Romero Morales', '2'),
  ('2-gael-ruiz', 'Gael Ruiz', '2'),
  ('2-sekhani-simmons-vertison', 'Sekhani Simmons-Vertison', '2'),
  ('2-adrian-yanez-jasso', 'Adrian Yanez Jasso', '2'),
  ('2-olivia-zamora', 'Olivia Zamora', '2'),
  ('2-kayden-morgan', 'Kayden Morgan', '2'),
  ('2-selena-ramos-rangel', 'Selena Ramos Rangel', '2'),
  ('2-ava-meribe', 'Ava Meribe', '2'),
  ('2-elijah-lewis', 'Elijah Lewis', '2'),
  ('2-rosabelle-espinoza-sanchez', 'Rosabelle Espinoza-Sanchez', '2'),
  ('2-michael-salinas', 'Michael Salinas', '2'),
  ('2-mateo-tinoco', 'Mateo Tinoco', '2'),
  ('2-silas-haley', 'Silas Haley', '2'),
  ('2-jaylene-rico-adame', 'Jaylene Rico Adame', '2'),
  ('3-ivanna-barahona-bravo', 'Ivanna Barahona-Bravo', '3A'),
  ('3-arriya-chambers', 'Arriya Chambers', '3A'),
  ('3-hailey-gomez', 'Hailey Gomez', '3A'),
  ('3-virginia-gonzalez', 'Virginia Gonzalez', '3A'),
  ('3-nicholas-hernandez', 'Nicholas Hernandez', '3A'),
  ('3-valencia-johnson', 'Valencia Johnson', '3A'),
  ('3-bethany-king', 'Bethany King', '3A'),
  ('3-ashley-leon', 'Ashley Leon', '3A'),
  ('3-lena-morales', 'Lena Morales', '3A'),
  ('3-clarissa-odamah', 'Clarissa Odamah', '3A'),
  ('3-arlette-perez', 'Arlette Perez', '3A'),
  ('3-amara-prado', 'Amara Prado', '3A'),
  ('3-alyssa-reid', 'Alyssa Reid', '3A'),
  ('3-arturo-revimar', 'Arturo Revimar', '3A'),
  ('3-layza-rivera-vidales', 'Layza Rivera-Vidales', '3A'),
  ('3-sophia-silva', 'Sophia Silva', '3A'),
  ('3-takyrie-welch', 'Ta''Kyrie Welch', '3A'),
  ('3-genesis-ovalle', 'Genesis Ovalle', '3A'),
  ('3-daniel-rodriguez', 'Daniel Rodriguez', '3A'),
  ('3-frederico-ceja-prado', 'Frederico Ceja Prado', '3A'),
  ('3-anderson-carcamo-ortega', 'Anderson Carcamo-Ortega', '3B'),
  ('3-izael-carmona', 'Izael Carmona', '3B'),
  ('3-zoe-castillo', 'Zoe Castillo', '3B'),
  ('3-romina-gonzalez', 'Romina Gonzalez', '3B'),
  ('3-nathaniel-jones', 'Nathaniel Jones', '3B'),
  ('3-santiago-julian', 'Santiago Julian', '3B'),
  ('3-genesis-lianres-mares', 'Genesis Lianres-Mares', '3B'),
  ('3-juliet-martinez-alvarenga', 'Juliet Martinez-Alvarenga', '3B'),
  ('3-natalie-mendoza', 'Natalie Mendoza', '3B'),
  ('3-alexa-olmeda', 'Alexa Olmeda', '3B'),
  ('3-alyssa-ortiz', 'Alyssa Ortiz', '3B'),
  ('3-penelope-quintero-alba', 'Penelope Quintero-Alba', '3B'),
  ('3-tiana-rodriguez-garcia', 'Tiana Rodriguez-Garcia', '3B'),
  ('3-yareli-ruiz-martinez', 'Yareli Ruiz-Martinez', '3B'),
  ('3-joseph-tavera', 'Joseph Tavera', '3B'),
  ('3-aiden-armijo', 'Aiden Armijo', '3B'),
  ('3-cristian-deleon', 'Cristian Deleon', '3B'),
  ('3-isabella-romero', 'Isabella Romero', '3B'),
  ('3-noe-arrellanes', 'Noe Arrellanes', '3B'),
  ('3-alejandra-chavez', 'Alejandra Chavez', '3B'),
  ('3-tylind-marshall-head', 'Tylind Marshall-Head', '3B'),
  ('4-nathalie-benitez', 'Nathalie Benitez', '4'),
  ('4-victoria-coria', 'Victoria Coria', '4'),
  ('4-azazel-harris-guerra', 'Azazel Harris Guerra', '4'),
  ('4-esther-hernandez-alvarenga', 'Esther Hernandez Alvarenga', '4'),
  ('4-nyla-joseph', 'Nyla Joseph', '4'),
  ('4-major-madison', 'Major Madison', '4'),
  ('4-emma-martinez', 'Emma Martinez', '4'),
  ('4-madalyn-moreno', 'Madalyn Moreno', '4'),
  ('4-raziel-romero', 'Raziel Romero', '4'),
  ('4-nicholas-shah', 'Nicholas Shah', '4'),
  ('4-champion-taylor', 'Champion Taylor', '4'),
  ('4-reagyn-taylor', 'Reagyn Taylor', '4'),
  ('4-ella-triplett', 'Ella Triplett', '4'),
  ('4-frida-dominguez', 'Frida Dominguez', '4'),
  ('4-max-arciva-martinez', 'Max Arciva-Martinez', '4'),
  ('4-eiden-rodriguez', 'Eiden Rodriguez', '4'),
  ('4-janari-bradley', 'Janari Bradley', '4'),
  ('4-moises-gomez', 'Moises Gomez', '4'),
  ('4-lee-gonzalez', 'Lee Gonzalez', '4'),
  ('4-journee-tyson', 'Journee Tyson', '4'),
  ('4-kensli-williams', 'Kensli Williams', '4'),
  ('5-aiden-aguilar', 'Aiden Aguilar', '5A'),
  ('5-ariel-aguilar', 'Ariel Aguilar', '5A'),
  ('5-mykael-alvarenga', 'Mykael Alvarenga', '5A'),
  ('5-jacob-beltran', 'Jacob Beltran', '5A'),
  ('5-alisandra-campos', 'Alisandra Campos', '5A'),
  ('5-camila-ceron', 'Camila Ceron', '5A'),
  ('5-yasmine-clark', 'Yasmine Clark', '5A'),
  ('5-joshua-corralejo', 'Joshua Corralejo', '5A'),
  ('5-kayla-green', 'Kayla Green', '5A'),
  ('5-elias-hall', 'Elias Hall', '5A'),
  ('5-ayden-johnson', 'Ayden Johnson', '5A'),
  ('5-gloria-jones', 'Gloria Jones', '5A'),
  ('5-yesemi-lara', 'Yesemi Lara', '5A'),
  ('5-zamaya-smith', 'Zamaya Smith', '5A'),
  ('5-nathan-tabora-molina', 'Nathan Tabora-Molina', '5A'),
  ('5-jenaro-terrazas', 'Jenaro Terrazas', '5A'),
  ('5-daniella-vazquez-sandate', 'Daniella Vazquez-Sandate', '5A'),
  ('5-adelynn-aguilar', 'Adelynn Aguilar', '5A'),
  ('5-laura-diego', 'Laura Diego', '5A'),
  ('5-christopher-aguilar-gomez', 'Christopher Aguilar-Gomez', '5B'),
  ('5-jose-brito-guardado', 'Jose Brito-Guardado', '5B'),
  ('5-isabella-bado', 'Isabella Bado', '5B'),
  ('5-amora-carter', 'Amora Carter', '5B'),
  ('5-jacob-jordan', 'Jacob Jordan', '5B'),
  ('5-rhylee-martin', 'Rhylee Martin', '5B'),
  ('5-dylan-mondragon-trujillo', 'Dylan Mondragon-Trujillo', '5B'),
  ('5-miley-nguyen', 'Miley Nguyen', '5B'),
  ('5-isair-olmeda', 'Isair Olmeda', '5B'),
  ('5-mikeyla-perez', 'Mikeyla Perez', '5B'),
  ('5-alexis-rivera-canales', 'Alexis Rivera-Canales', '5B'),
  ('5-jayonni-vertison', 'Jayonni Vertison', '5B'),
  ('5-natalie-williamson', 'Natalie Williamson', '5B'),
  ('5-alexia-alvina-gonzalez', 'Alexia Alvina-Gonzalez', '5B'),
  ('5-alexander-delarosa', 'Alexander Delarosa', '5B'),
  ('5-michael-rogers', 'Michael Rogers', '5B'),
  ('5-kevin-garcia', 'Kevin Garcia', '5B'),
  ('5-natalie-luna', 'Natalie Luna', '5B'),
  ('5-anthony-silva', 'Anthony Silva', '5B'),
  ('5-madylynn-mendoza', 'Madylynn Mendoza', '5B'),
  ('6-alexandra-alonso', 'Alexandra Alonso', '6A'),
  ('6-mateo-benitez', 'Mateo Benitez', '6A'),
  ('6-kendra-flores-desantiago', 'Kendra Flores-DeSantiago', '6A'),
  ('6-hector-gonzalez-laureano', 'Hector Gonzalez-Laureano', '6A'),
  ('6-zaylee-hamilton', 'Zaylee Hamilton', '6A'),
  ('6-vivienne-harris-guerra', 'Vivienne Harris-Guerra', '6A'),
  ('6-daleyza-hernandez', 'Daleyza Hernandez', '6A'),
  ('6-sabine-jimenez', 'Sabine Jimenez', '6A'),
  ('6-jacob-moreno', 'Jacob Moreno', '6A'),
  ('6-damian-rodriguez', 'Damian Rodriguez', '6A'),
  ('6-haylee-tavera', 'Haylee Tavera', '6A'),
  ('6-jade-llanas', 'Jade Llanas', '6A'),
  ('6-nathalia-rodriguez-sequera', 'Nathalia Rodriguez-Sequera', '6A'),
  ('6-liosmel-ortega', 'Liosmel Ortega', '6A'),
  ('6-alex-rojas', 'Alex Rojas', '6A'),
  ('6-devin-roberson', 'Devin Roberson', '6A'),
  ('6-jayden-acevedo-adame', 'Jayden Acevedo Adame', '6A'),
  ('6-diego-borjas', 'Diego Borjas', '6A'),
  ('6-dakarion-forest', 'Dakarion Forest', '6A'),
  ('6-kyrie-harris', 'Kyrie Harris', '6A'),
  ('6-alberto-benitez', 'Alberto Benitez', '6B'),
  ('6-evelyn-galindo', 'Evelyn Galindo', '6B'),
  ('6-ramses-gonzales', 'Ramses Gonzales', '6B'),
  ('6-abigail-gonzales-cervantez', 'Abigail Gonzales-Cervantez', '6B'),
  ('6-trinity-johnson', 'Trinity Johnson', '6B'),
  ('6-camila-molina', 'Camila Molina', '6B'),
  ('6-ezequiel-perez', 'Ezequiel Perez', '6B'),
  ('6-anelie-pinales', 'Anelie Pinales', '6B'),
  ('6-matthew-quintero', 'Matthew Quintero', '6B'),
  ('6-dylan-tabora-molina', 'Dylan Tabora-Molina', '6B'),
  ('6-ethan-torres', 'Ethan Torres', '6B'),
  ('6-jacob-ulloa', 'Jacob Ulloa', '6B'),
  ('6-ridlee-lopez', 'Ridlee Lopez', '6B'),
  ('6-daniella-romero', 'Daniella Romero', '6B'),
  ('6-fatima-alsamahi', 'Fatima Alsamahi', '6B'),
  ('6-lindsay-luna', 'Lindsay Luna', '6B'),
  ('6-peyton-harris', 'Peyton Harris', '6B'),
  ('6-gianna-jeronimo', 'Gianna Jeronimo', '6B'),
  ('6-cayden-pearson', 'Cayden Pearson', '6B'),
  ('6-sophia-rodriguez-sequera', 'Sophia Rodriguez Sequera', '6B'),
  ('7-vonnie-alanis', 'Vonnie Alanis', '7A'),
  ('7-elisa-benitez', 'Elisa Benitez', '7A'),
  ('7-brayden-bertram', 'Brayden Bertram', '7A'),
  ('7-paola-chavez', 'Paola Chavez', '7A'),
  ('7-evelyn-robles', 'Evelyn Robles', '7A'),
  ('7-joshua-farrar', 'Joshua Farrar', '7A'),
  ('7-kenneth-gonzalez', 'Kenneth Gonzalez', '7A'),
  ('7-bryzon-grant', 'Bryzon Grant', '7A'),
  ('7-matthew-mendoza', 'Matthew Mendoza', '7A'),
  ('7-alexa-perez', 'Alexa Perez', '7A'),
  ('7-samuel-williamson', 'Samuel Williamson', '7A'),
  ('7-blake-ayala', 'Blake Ayala', '7A'),
  ('7-danica-dominguez', 'Danica Dominguez', '7A'),
  ('7-jesus-lara-garcia', 'Jesus Lara-Garcia', '7A'),
  ('7-jose-rodriguez-lopez', 'Jose Rodriguez-Lopez', '7A'),
  ('7-angel-martinez', 'Angel Martinez', '7A'),
  ('7-preston-kramer', 'Preston Kramer', '7A'),
  ('7-jakaylen-allen', 'Ja''Kaylen Allen', '7A'),
  ('7-allen-bradley', 'Allen Bradley', '7A'),
  ('7-alana-clark', 'Alana Clark', '7A'),
  ('7-jeremiah-clement', 'Jeremiah Clement', '7A'),
  ('7-markus-colbert', 'Markus Colbert', '7A'),
  ('7-arianna-corralejo', 'Arianna Corralejo', '7A'),
  ('7-susana-frias', 'Susana Frias', '7A'),
  ('7-brayden-king', 'Brayden King', '7A'),
  ('7-jay-ortiz', 'Jay Ortiz', '7A'),
  ('7-keyner-perez', 'Keyner Perez', '7A'),
  ('7-carlos-revimar', 'Carlos Revimar', '7A'),
  ('7-sofia-rivas-alvarenga', 'Sofia Rivas-Alvarenga', '7A'),
  ('7-evelyn-de-la-cruz', 'Evelyn De La Cruz', '7A'),
  ('7-isabella-vazquez', 'Isabella Vazquez', '7A'),
  ('7-paul-williams', 'Paul Williams', '7A'),
  ('7-abdullah-alsamahi', 'Abdullah Alsamahi', '7A'),
  ('7-jordan-eke', 'Jordan Eke', '7A'),
  ('7-deajah-forest', 'Deajah Forest', '7A'),
  ('8-christopher-aguilar-borrego', 'Christopher Aguilar-Borrego', '8A'),
  ('8-wilson-armendariz', 'Wilson Armendariz', '8A'),
  ('8-jafeth-barahona', 'Jafeth Barahona', '8A'),
  ('8-armani-carter', 'Armani Carter', '8A'),
  ('8-franciso-de-la-cruz', 'Franciso De La Cruz', '8A'),
  ('8-makenzie-englebrecht', 'Makenzie Englebrecht', '8A'),
  ('8-alfredo-galvan', 'Alfredo Galvan', '8A'),
  ('8-azrael-harris-guerra', 'Azrael Harris-Guerra', '8A'),
  ('8-arturo-hernandez', 'Arturo Hernandez', '8A'),
  ('8-ivyanna-madison', 'Ivyanna Madison', '8A'),
  ('8-carly-molina', 'Carly Molina', '8A'),
  ('8-aaron-montanez', 'Aaron Montanez', '8A'),
  ('8-allison-olmeda', 'Allison Olmeda', '8A'),
  ('8-alexis-roman', 'Alexis Roman', '8A'),
  ('8-khyvon-royals', 'Khyvon Royals', '8A'),
  ('8-jonathan-tavera', 'Jonathan Tavera', '8A'),
  ('8-amy-torres', 'Amy Torres', '8A'),
  ('8-canelo-vasquez', 'Canelo Vasquez', '8A'),
  ('8-evan-varela', 'Evan Varela', '8A'),
  ('8-mateo-rodriguez', 'Mateo Rodriguez', '8A'),
  ('8-erick-anaya-jimenz', 'Erick Anaya-Jimenz', '8B'),
  ('8-abigail-arranda-gomez', 'Abigail Arranda-Gomez', '8B'),
  ('8-brayan-campos-contreras', 'Brayan Campos-Contreras', '8B'),
  ('8-casye-flores-desantiago', 'Casye Flores-DeSantiago', '8B'),
  ('8-sarah-garcia', 'Sarah Garcia', '8B'),
  ('8-andres-gonzalez-laureano', 'Andres Gonzalez-Laureano', '8B'),
  ('8-nathan-guitierrez', 'Nathan Guitierrez', '8B'),
  ('8-liz-guzman', 'Liz Guzman', '8B'),
  ('8-nathan-madison', 'Nathan Madison', '8B'),
  ('8-dariel-palacios', 'Dariel Palacios', '8B'),
  ('8-ariella-pinales', 'Ariella Pinales', '8B'),
  ('8-elimar-ramirez', 'Elimar Ramirez', '8B'),
  ('8-edwin-rivera-vidales', 'Edwin Rivera-Vidales', '8B'),
  ('8-juliebeth-rocha', 'Juliebeth Rocha', '8B'),
  ('8-jacob-rodriguez', 'Jacob Rodriguez', '8B'),
  ('8-dania-terrazas-areola', 'Dania Terrazas-Areola', '8B'),
  ('8-sophie-triplet', 'Sophie Triplet', '8B'),
  ('8-semaj-ward', 'Sema''J Ward', '8B'),
  ('8-edgar-rodriguez', 'Edgar Rodriguez', '8B'),
  ('8-amber-costello', 'Amber Costello', '8B'),
  ('8-lorrion-pearson', 'Lorrion Pearson', '8B'),
  ('9-emily-alderete', 'Emily Alderete', '9'),
  ('9-anthony-aranda-gomez', 'Anthony Aranda-Gomez', '9'),
  ('9-daniel-benitez', 'Daniel Benitez', '9'),
  ('9-keyla-brito-morales', 'Keyla Brito-Morales', '9'),
  ('9-kyrah-brown', 'Kyrah Brown', '9'),
  ('9-camila-campos-herrera', 'Camila Campos-Herrera', '9'),
  ('9-israel-coria', 'Israel Coria', '9'),
  ('9-ayleen-gomez', 'Ayleen Gomez', '9'),
  ('9-diego-gonon', 'Diego Gonon', '9'),
  ('9-kevin-gonzalez', 'Kevin Gonzalez', '9'),
  ('9-ryan-mendoza', 'Ryan Mendoza', '9'),
  ('9-jayden-morales-alvarenga', 'Jayden Morales Alvarenga', '9'),
  ('9-alec-ortega', 'Alec Ortega', '9'),
  ('9-genaro-santiago', 'Genaro Santiago', '9'),
  ('9-aaron-trejo', 'Aaron Trejo', '9'),
  ('9-cristopher-yanez-jasso', 'Cristopher Yanez Jasso', '9'),
  ('9-yulisa-valentin-corona', 'Yulisa Valentin Corona', '9'),
  ('9-louis-rogers', 'Louis Rogers', '9'),
  ('9-kendalynn-cameron', 'Kendalynn Cameron', '9'),
  ('9-fernando-escalera', 'Fernando Escalera', '9'),
  ('9-christian-cyrus', 'Christian Cyrus', '9'),
  ('9-jayden-trimble', 'Jayden Trimble', '9'),
  ('10-angel-aguilar', 'Angel Aguilar', '10'),
  ('10-eva-alvarez', 'Eva Alvarez', '10'),
  ('10-dayanara-antunez', 'Dayanara Antunez', '10'),
  ('10-narely-barrientos', 'Narely Barrientos', '10'),
  ('10-alfonso-camacho-ibarra', 'Alfonso Camacho Ibarra', '10'),
  ('10-angel-campos', 'Angel Campos', '10'),
  ('10-kimberly-de-la-cruz', 'Kimberly De La Cruz', '10'),
  ('10-kamiyah-dixson', 'Kamiyah Dixson', '10'),
  ('10-kendall-dixson', 'Kendall Dixson', '10'),
  ('10-jayden-galindo', 'Jayden Galindo', '10'),
  ('10-julianna-galvan', 'Julianna Galvan', '10'),
  ('10-isis-garcia', 'Isis Garcia', '10'),
  ('10-jazmin-gonon', 'Jazmin Gonon', '10'),
  ('10-adrian-houston', 'Adrian Houston', '10'),
  ('10-alexa-jackson', 'Alexa Jackson', '10'),
  ('10-tyla-johnson', 'Tyla Johnson', '10'),
  ('10-jerome-madison', 'Jerome Madison', '10'),
  ('10-israel-negrete', 'Israel Negrete', '10'),
  ('10-justin-ornelas', 'Justin Ornelas', '10'),
  ('10-jayden-ramirez', 'Jayden Ramirez', '10'),
  ('10-damian-reyna-zavala', 'Damian Reyna Zavala', '10'),
  ('10-alexander-rojas', 'Alexander Rojas', '10'),
  ('10-joshua-sabin', 'Joshua Sabin', '10'),
  ('10-preston-sosa', 'Preston Sosa', '10'),
  ('10-nicolas-ulloa', 'Nicolas Ulloa', '10'),
  ('10-esmeralda-sierra', 'Esmeralda Sierra', '10'),
  ('10-michael-lesher', 'Michael Lesher', '10'),
  ('11-alex-acosta-matthews', 'Alex Acosta Matthews', '11'),
  ('11-billy-andablo', 'Billy Andablo', '11'),
  ('11-jair-antunez', 'Jair Antunez', '11'),
  ('11-luis-aragones', 'Luis Aragones', '11'),
  ('11-justin-arriaga', 'Justin Arriaga', '11'),
  ('11-joshua-gomez', 'Joshua Gomez', '11'),
  ('11-quasean-ward', 'Qua''Sean Ward', '11'),
  ('11-susana-padron', 'Susana Padron', '11'),
  ('11-angel-moore', 'Angel Moore', '11'),
  ('11-jimaya-robertson', 'Jimaya Robertson', '11'),
  ('12-paulo-aguilar', 'Paulo Aguilar', '12'),
  ('12-alexis-alderete', 'Alexis Alderete', '12'),
  ('12-yareli-alderete', 'Yareli Alderete', '12'),
  ('12-alan-alonso', 'Alan Alonso', '12'),
  ('12-haydy-alvarenga', 'Haydy Alvarenga', '12'),
  ('12-stephanie-arias', 'Stephanie Arias', '12'),
  ('12-marilyn-cantu', 'Marilyn Cantu', '12'),
  ('12-seth-clement', 'Seth Clement', '12'),
  ('12-cohen-engelbrecht', 'Cohen Engelbrecht', '12'),
  ('12-uriel-flores-desantiago', 'Uriel Flores DeSantiago', '12'),
  ('12-aleisha-gomez', 'Aleisha Gomez', '12'),
  ('12-vanecia-lesher', 'Vanecia Lesher', '12'),
  ('12-diana-novas', 'Diana Novas', '12'),
  ('12-emily-peraza', 'Emily Peraza', '12'),
  ('12-saige-reid', 'Saige Reid', '12'),
  ('12-kendra-rojas', 'Kendra Rojas', '12'),
  ('12-dametrias-shed', 'Da''Metrias Shed', '12'),
  ('12-issac-terron', 'Issac Terron', '12'),
  ('12-cordell-henderson', 'Cordell Henderson', '12');

alter publication supabase_realtime add table public.class_roster;

create function public.remove_class_student(p_student_id text)
returns void
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_class_code text;
begin
  perform pg_advisory_xact_lock(hashtextextended(p_student_id, 0));

  select class_code into v_class_code from public.class_roster where id = p_student_id;
  if not found then
    return;
  end if;
  if not exists (
    select 1 from public.teacher_classes
    where teacher_id = auth.uid() and class_code = v_class_code
  ) then
    raise exception 'You can only remove students from your assigned classes' using errcode = '42501';
  end if;
  if exists (
    select 1 from public.student_status where student_id = p_student_id and status = 'OUT'
  ) then
    raise exception 'Check the student back in before removing them' using errcode = '23514';
  end if;

  delete from public.class_roster where id = p_student_id;
end
$function$;

revoke all on function public.remove_class_student(text) from public, anon;
grant execute on function public.remove_class_student(text) to authenticated;

-- Some deployments have this signature with a different return type.
-- PostgreSQL requires dropping it before replacing its return type.
do $migration$
begin
  if exists (
    select 1
    from pg_catalog.pg_proc
    where oid = to_regprocedure('public.set_student_hallway_status(text,text,text,text,text,text)')
      and prorettype <> 'pg_catalog.void'::regtype
  ) then
    drop function public.set_student_hallway_status(text,text,text,text,text,text);
  end if;
end
$migration$;

create or replace function public.set_student_hallway_status(
  p_student_id text,
  p_status text,
  p_student_name text,
  p_grade text,
  p_section text default null,
  p_destination text default null
) returns void
language plpgsql
security definer
set search_path = public
as $function$
declare
  v_now timestamptz := clock_timestamp();
  v_current_status text;
  v_class_code text;
begin
  if auth.uid() is null then
    raise exception 'Unauthorized';
  end if;
  if p_status is null or p_status not in ('IN', 'OUT') then
    raise exception 'Invalid hallway status';
  end if;
  if p_status = 'OUT' and (p_destination is null or p_destination not in ('RESTROOM','NURSE','FRONT_OFFICE','SERVICES','WATER','ADMINISTRATOR','OTHER')) then
    raise exception 'A valid destination is required when marking a student OUT';
  end if;
  if p_status = 'IN' and p_destination is not null then
    raise exception 'Destination must be NULL when marking a student IN';
  end if;

  -- A transaction-scoped lock serializes updates even before a student's first
  -- student_status row exists. The existing partial unique index remains a
  -- second layer of one-open-event protection.
  perform pg_advisory_xact_lock(hashtextextended(p_student_id, 0));
  -- Read the canonical roster inside the same lock used for removal.
  select name, class_code into p_student_name, v_class_code
  from public.class_roster where id = p_student_id;
  if not found then
    raise exception 'Student is no longer on the roster';
  end if;
  p_grade := rtrim(v_class_code, 'AB');
  p_section := nullif(v_class_code, p_grade);

  select status into v_current_status
  from public.student_status
  where student_id = p_student_id
  for update;

  if p_status = 'OUT' then
    if v_current_status = 'OUT' then
      return;
    end if;
    insert into public.hallway_events
      (student_id, student_name, grade, section, destination, out_at)
    values
      (p_student_id, p_student_name, p_grade, p_section, p_destination, v_now);

    insert into public.student_status
      (student_id, student_name, grade, section, status, destination, out_at, updated_at)
    values
      (p_student_id, p_student_name, p_grade, p_section, 'OUT', p_destination, v_now, v_now)
    on conflict (student_id) do update set
      student_name = excluded.student_name,
      grade = excluded.grade,
      section = excluded.section,
      status = 'OUT',
      destination = excluded.destination,
      out_at = excluded.out_at,
      updated_at = excluded.updated_at;
  else
    if coalesce(v_current_status, 'IN') = 'IN' then
      return;
    end if;
    update public.hallway_events
    set in_at = v_now,
        duration_seconds = greatest(0, floor(extract(epoch from (v_now - out_at)))::integer)
    where student_id = p_student_id and in_at is null;
    if not found then
      raise exception 'No open hallway event exists';
    end if;

    update public.student_status
    set student_name = p_student_name,
        grade = p_grade,
        section = p_section,
        status = 'IN',
        destination = null,
        out_at = null,
        updated_at = v_now
    where student_id = p_student_id;
  end if;
end
$function$;

revoke all on function public.set_student_hallway_status(text,text,text,text,text,text) from public;
grant execute on function public.set_student_hallway_status(text,text,text,text,text,text) to authenticated;

commit;
