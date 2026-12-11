import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Namensänderung auf Antrag: Familienname (§§ 1 bis 3 NÄG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. NÄG § 1 (`NOR40257127`, ab 1. 9. 2024),
§ 2 (`NOR40217799`), § 3 (`NOR40217800`). Eine künftige Fassung ist nicht kundgemacht (Abfrage von
`ris.py gesetz` mit dem Datum 5. Dezember 2026: alle drei Paragraphen unverändert seit 2024 bzw. 2020).

Zitate:
* **§ 1 Abs 1 NÄG:** „Eine Änderung des Namens (§ 38 Abs. 2 PStG 2013) ist auf Antrag zu bewilligen, wenn
  ein Grund im Sinn des § 2 vorliegt, § 3 der Bewilligung nicht entgegensteht und die Namensänderung betrifft
  1. einen österreichischen Staatsbürger; 2. einen Staatenlosen oder eine Person ungeklärter
  Staatsangehörigkeit, wenn sie ihren gewöhnlichen Aufenthalt im Inland haben; 3. eine Person, die Flüchtling
  im Sinne der Konvention über die Rechtsstellung der Flüchtlinge, BGBl. Nr. 55/1955, und des Protokolls
  über die Rechtsstellung der Flüchtlinge, BGBl. Nr. 78/1974, ist oder deren Beziehungen zu ihrem
  Heimatstaat aus vergleichbar schwerwiegenden Gründen abgebrochen sind, wenn sie ihren Wohnsitz, mangels
  eines solchen ihren gewöhnlichen Aufenthalt im Inland hat.“
* **§ 1 Abs 2 bis 4 NÄG:** „Der Antragsteller muss – außer in den Fällen der Abs. 3 und 4 –
  entscheidungsfähig sein. Die Entscheidungsfähigkeit wird bei mündigen Minderjährigen vermutet.“ „Den
  Antrag einer nicht entscheidungsfähigen minderjährigen Person hat die mit der Pflege und Erziehung betraute
  Person (der Erziehungsberechtigte) einzubringen.“ „Der Antrag einer volljährigen nicht
  entscheidungsfähigen Person ist durch ihren gesetzlichen Vertreter einzubringen und zu bewilligen, wenn
  dies zur Wahrung ihres Wohles erforderlich ist.“ (Satz 2, nicht zitiert: Lehnt die vertretene Person die
  angestrebte Namensänderung ab, hat sie zu unterbleiben, außer ihr Wohl wäre sonst erheblich gefährdet.)
* **§ 2 Abs 1 NÄG:** „Ein Grund für die Änderung des Familiennamens liegt vor, wenn 1. der bisherige
  Familienname lächerlich oder anstößig wirkt; 2. der bisherige Familienname schwer auszusprechen oder zu
  schreiben ist; 3. der Antragsteller ausländischer Herkunft ist und einen Familiennamen erhalten will, der
  ihm die Einordnung im Inland erleichtert und der Antrag innerhalb von zwei Jahren nach dem Erwerb der
  österreichischen Staatsbürgerschaft gestellt wird; 4. der Antragsteller den Familiennamen erhalten will,
  den er bisher in gutem Glauben, dazu berechtigt zu sein, geführt hat; 5. der Antragsteller einen
  Familiennamen erhalten will, den er früher zu Recht geführt hat; 6. die Vor- und Familiennamen sowie der
  Tag der Geburt des Antragstellers mit den entsprechenden Daten einer anderen Person derart
  übereinstimmen, daß es zu Verwechslungen der Personen kommen kann; 7. der Antragsteller nach bereits
  erfolgter Namensbestimmung (§ 93b ABGB) einen Familiennamen nach §§ 93 bis 93c des Allgemeinen
  bürgerlichen Gesetzbuches – ABGB, JGS Nr. 946/1811 erhalten will; […] 8. der Antragsteller nach bereits
  erfolgter Namensbestimmung (§ 157 Abs. 1 ABGB) einen Familiennamen nach § 155 ABGB erhalten will; 9. der
  Antragsteller einen § 155 ABGB entsprechenden Familiennamen der Person erhalten will, der die Obsorge
  für ihn zukommt oder in deren Pflege er sich befindet und das Pflegeverhältnis nicht nur für kurze Zeit
  beabsichtigt ist; 9a. der Antragsteller, der neben der österreichischen Staatsbürgerschaft eine weitere
  Staatsangehörigkeit besitzt, einen Familiennamen erhalten will, den er nach einem anderen Personalstatut
  bereits rechtmäßig führt und Ziel der Namensänderung ist, nach den beiden Heimatrechten denselben Namen
  zu führen; 10. der Antragsteller glaubhaft macht, daß die Änderung des Familiennamens notwendig ist, um
  unzumutbare Nachteile in wirtschaftlicher Hinsicht oder in seinen sozialen Beziehungen zu vermeiden und
  diese Nachteile auf andere Weise nicht abgewendet werden können; 10a. der Antragsteller glaubhaft macht,
  Opfer im Sinne des § 65 Z 1 lit. a Strafprozessordnung – StPO, BGBl. Nr. 631/1975, zu sein und dass eine
  Änderung des Familiennamens Straftaten im Sinne des § 65 Z 1 lit. a StPO vorbeugen kann; 11. der
  Antragsteller aus sonstigen Gründen einen anderen Familiennamen wünscht.“
* **§ 3 Abs 1 NÄG:** „Die Änderung des Familiennamens oder Vornamens darf nicht bewilligt werden, wenn 1. die
  Änderung des Familiennamens die Umgehung von Rechtsvorschriften ermöglichen würde; 2. der beantragte
  Familienname lächerlich, anstößig oder für die Kennzeichnung von Personen im Inland nicht gebräuchlich
  ist; 3. der beantragte Familienname von einer anderen Person rechtmäßig geführt wird, der ein berechtigtes
  Interesse am Ausschluß des Antragstellers von der Führung des gleichen Familiennamens zukommt; dies gilt
  nicht in den Fällen des § 2 Abs. 1 Z 5 und 7 bis 9; 4. Der beantragte Familienname aus mehreren Namen
  zusammengesetzt ist; 5. die beantragte Änderung des Familiennamens nach § 2 Abs. 1 Z 1 bis 3, 6, 10 und
  11 oder des Vornamens nach § 2 Abs. 2, gegebenenfalls in Verbindung mit § 2 Abs. 1 Z 1 bis 3, 6, 10 und
  11, dazu führen würde, daß eine Verwechslungsfähigkeit mit einer anderen Person im Sinn des § 2 Abs. 1 Z
  6 eintritt; 6. die beantragte Änderung des Familiennamens oder Vornamens dem Wohl einer hievon
  betroffenen, minderjährigen oder nicht entscheidungsfähigen Person abträglich ist; 7. der beantragte
  Vorname nicht gebräuchlich ist oder als erster Vorname nicht dem Geschlecht des Antragstellers
  entspricht; 8. der Antragsteller die Änderung eines Familiennamens oder Vornamens beantragt, den er durch
  eine Namensänderung auf Grund eines von ihm selbst gestellten Antrags innerhalb der letzten zehn Jahre
  erhalten hat; dies gilt nicht, wenn die Namensänderung nach § 2 Abs. 1 Z 5 bis 9a oder 10a erfolgen
  soll.“
* **§ 3 Abs 2 NÄG:** „Die Namensänderung ist jedoch zulässig, wenn 1. im Fall des Abs. 1 Z 4 eine
  Namensänderung nach § 2 Abs. 1 Z 5, 7 bis 9a beantragt wird; 2. im Fall des Abs. 1 Z 5 der Antragsteller
  aus besonders gewichtigen Gründen einen bestimmten Familiennamen wünscht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NÄG §2"` und `"NÄG §3"` beim VwGH (die Abfrage mit dem Titel „Namensänderungsgesetz“
liefert keine Treffer, das RIS führt die Norm als „NÄG 1988“). Wörtlich aus den Rechtssätzen:
* **VwGH Ra 2024/01/0412 (RS, 15. 5. 2025, ECLI:AT:VWGH:2025:RA2024010412.L01 und .L03), Ra 2024/01/0362:**
  „Nach dem allgemeinen Sprachgebrauch wird ‚gebräuchlich‘ als ‚üblich‘ oder ‚(weit) verbreitet‘
  verstanden“ (§ 3 Abs 1 Z 2); eine „Eigenkreation eines Familiennamens ohne realen Bezugspunkt in der
  gesellschaftlichen Entwicklung der Namen im Inland bzw. eines Österreichbezuges aufgrund der belegten
  historischen Genealogie“ ist „nicht zulässig“; nach dem Gesetzeswortlaut ist auf das Inland abzustellen.
* **VwGH Ra 2025/01/0042 (ECLI:AT:VWGH:2026:RA2025010042.L01, .L02):** Der nicht obsorgeberechtigte
  Elternteil kann mit Aussicht auf Erfolg nur solche Gründe gegen die Namensänderung des Kindes vorbringen,
  aus denen sich ergibt, dass die Führung des bisherigen Namens dem Wohl des Kindes besser entspricht und die
  Änderung dem Kindeswohl „abträglich“ wäre (§ 3 Abs 1 Z 6); mit der Angleichung an das aktuelle Umfeld
  (§ 2 Abs 1 Z 9) habe der Gesetzgeber psychische Belastungen des Kindes „jedenfalls im Regelfall“ als nicht
  überwiegend nachteilig bewertet.
Im Modell ist das Kindeswohl (`kindeswohlAbtraeglich`), die Üblichkeit des Namens (`beantragterNameUnzulaessig`)
und die Parteistellung des anderen Elternteils Sache des Aufrufers (Parameter); die Rechtssätze sind
Auslegungshilfen, keine Modellsätze.

## Befunde

* **Kindeswohl schlägt jeden Grund (`kindeswohl_versagt_immer`):** Für kein Grundmuster des § 2 gibt es eine
  Ausnahme von § 3 Abs 1 Z 6: Ist die Änderung dem Wohl einer betroffenen minderjährigen oder nicht
  entscheidungsfähigen Person abträglich, wird sie nie bewilligt.
* **Ohne Hindernis ist jeder vorliegende Grund genug (`ohne_hindernis_bewilligt`):** Liegt ein Grund nach
  § 2 Abs 1 vor, steht § 3 nicht entgegen und ist der Antragsteller erfasst, ist zu bewilligen
  (§ 1 Abs 1; „Wunschname“ nach Z 11 eingeschlossen, solange kein § 3 entgegensteht).
* **Zehn-Jahres-Sperre gilt außer bei Z 5 bis 9a und 10a (`sperre_nicht_bei_frueherem_namen`,
  `sperre_bei_wunschname`):** Wer seinen Namen auf eigenen Antrag vor weniger als zehn Jahren geändert hat,
  darf ihn nach Z 1 bis 4, 10 und 11 nicht erneut ändern, wohl aber nach § 2 Abs 1 Z 5 bis 9a und 10a
  (§ 3 Abs 1 Z 8); die Sätze belegen es für Z 5 und Z 11.
* **Mehrere Namen nur bei Rückkehr oder Ehe- und Kindesnamen (`mehrere_namen_ausnahme`,
  `mehrere_namen_wunsch_versagt`):** Ein zusammengesetzter Name wird nach Z 11 versagt, nach Z 5 und 7 bis 9a
  nicht (§ 3 Abs 2 Z 1).

* **„Besonders gewichtige Gründe“ sind eine Wertung (`entscheide_wie_bisher`, `entscheide_monoton`, `entscheide_exakt`,
  `entscheide_offen_beispiele`):** Ob der Antragsteller aus besonders gewichtigen Gründen einen bestimmten Familiennamen wünscht
  (§ 3 Abs 2 Z 2), ist ein unbestimmter Rechtsbegriff, kein Faktum; die Wertung steht im Modell auf `offen`, bis jemand sie entscheidet
  (früher `Bool := false`, also stillschweigend „keine gewichtigen Gründe“, damit Verwechslungsfähigkeit immer ein Hindernis).
  `entscheide` rechnet bei offener Wertung beide Ausgänge (`entscheideBei … true` und `… false`): Sind sie gleich (die Wertung spielt keine
  Rolle, etwa ohne Verwechslungsgefahr oder bei einem anderen Grund, der ohne Hindernis bewilligt), bleibt es dabei, sonst ist das Ergebnis
  `gewichtigeGruendeOffen` (weder bewilligt noch versagt). Das ist die Supervaluation der früheren Bool-Fassung; sie ist hier grob in
  dem Sinn, dass auch ein Unterschied nur in der Liste der Versagungsgründe (`versagt`) das Ergebnis offen lässt.

**Annahmen:** (1) Nur der Familienname; Vornamen (§ 2 Abs 2, § 3 Abs 1 Z 7) sind nicht modelliert. (2) Die
Tatsachen hinter einem Grund (etwa „lächerlich“) und die Hindernisse sind Parameter; „glaubhaft machen“ ist
ein Wahrheitswert. (3) Mehrere geltend gemachte Gründe: bewilligt wird, wenn es für **einen** vorliegenden
Grund kein Hindernis gibt (die Ausnahmen in § 3 hängen vom Grund ab); das ist Modellannahme, kein
Gesetzeswortlaut. (4) „Innerhalb der letzten zehn Jahre“ heißt im Modell weniger als 120 Monate.

## Nicht modelliert

* Verfahren (Behörde, Parteistellung, Entscheidungsfrist) und Gebühren oder Kosten der Namensänderung: im
  RIS-Text von §§ 1 bis 3 nicht enthalten, daher keine Zahlen. (Eine Verwaltungsabgabe oder Gebühr nach
  anderen Vorschriften wäre gesondert aus dem RIS zu belegen.)
* Vornamen (§ 2 Abs 2, § 3 Abs 1 Z 7), Entfernung sonstiger Namen (§ 2 Abs 3), die Prüfung der
  Staatsangehörigkeit und des Aufenthalts im Einzelnen (nur als `Zugehoerigkeit`), Wirkung auf Kinder und
  Ehegatten (§§ 4 ff NÄG).
* § 1 Abs 4 Satz 2 (Ablehnung durch die vertretene volljährige Person, außer erhebliche Gefährdung ihres
  Wohles), Anschluss an das Passgesetz und andere Urkunden nach der Namensänderung.
* Die Frage, wer als „betroffene Person“ in Z 6 gilt, und das Gewicht besonders gewichtiger Gründe (§ 3
  Abs 2 Z 2): Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NAeG.Namensaenderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 1 NÄG: Wen die Namensänderung betrifft. -/
inductive Zugehoerigkeit where
  /-- Z 1: österreichischer Staatsbürger. -/
  | staatsbuerger
  /-- Z 2: Staatenloser oder ungeklärte Staatsangehörigkeit, gewöhnlicher Aufenthalt im Inland. -/
  | staatenlosImInland
  /-- Z 3: Flüchtling oder Abbruch der Beziehungen zum Heimatstaat, Wohnsitz oder Aufenthalt im Inland. -/
  | fluechtlingImInland
  /-- Andere Personen, oder ohne den geforderten Inlandsbezug: von § 1 Abs 1 nicht erfasst. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1 bis 3 NÄG: erfasste Antragsteller. -/
def Zugehoerigkeit.erfasst : Zugehoerigkeit → Bool
  | .nichtErfasst => false
  | _ => true

/-- Die Gründe für die Änderung des Familiennamens, § 2 Abs 1 NÄG. Die Tatsachen werden als gegeben
    angenommen, soweit der Konstruktor keine Zahl oder Glaubhaftmachung verlangt. -/
inductive Grund where
  /-- Z 1: bisheriger Name lächerlich oder anstößig. -/
  | z1
  /-- Z 2: bisheriger Name schwer auszusprechen oder zu schreiben. -/
  | z2
  /-- Z 3: ausländischer Herkunft, Name erleichtert die Einordnung; `monate` seit Erwerb der
      Staatsbürgerschaft (Antrag innerhalb von zwei Jahren). -/
  | z3 (monate : Nat)
  /-- Z 4: Namen, den man in gutem Glauben geführt hat. -/
  | z4
  /-- Z 5: früher zu Recht geführter Name. -/
  | z5
  /-- Z 6: Verwechslungsgefahr mit anderer Person (Vor- und Familienname, Geburtstag). -/
  | z6
  /-- Z 7: nach erfolgter Bestimmung des Ehenamens (§ 93b ABGB) ein Name nach §§ 93 bis 93c ABGB. -/
  | z7
  /-- Z 8: nach erfolgter Bestimmung (§ 157 Abs 1 ABGB) ein Name nach § 155 ABGB. -/
  | z8
  /-- Z 9: Name der obsorgeberechtigten oder pflegenden Person (§ 155 ABGB entsprechend). -/
  | z9
  /-- Z 9a: Doppelstaatsbürger, Name nach anderem Personalstatut. -/
  | z9a
  /-- Z 10: unzumutbare Nachteile, glaubhaft gemacht und anders nicht abwendbar. -/
  | z10 (glaubhaft nichtAndersAbwendbar : Bool)
  /-- Z 10a: Opfer einer Straftat (§ 65 Z 1 lit a StPO), glaubhaft gemacht. -/
  | z10a (glaubhaft : Bool)
  /-- Z 11: sonstiger Wunsch. -/
  | z11
  deriving DecidableEq, Repr

/-- § 2 Abs 1 NÄG: Liegt der geltend gemachte Grund vor? Z 3: höchstens 24 Monate seit dem Erwerb der
    Staatsbürgerschaft; Z 10 und 10a: Glaubhaftmachung (und bei Z 10: keine andere Abhilfe). -/
def Grund.liegtVor : Grund → Bool
  | .z3 m => m ≤ 24
  | .z10 g a => g && a
  | .z10a g => g
  | _ => true

/-- Die Hindernisse nach § 3 Abs 1 NÄG, soweit sie den Familiennamen betreffen. -/
structure Hindernisse where
  /-- Z 1: die Änderung würde die Umgehung von Rechtsvorschriften ermöglichen. -/
  umgehung : Bool := false
  /-- Z 2: beantragter Name lächerlich, anstößig oder im Inland nicht gebräuchlich. -/
  beantragterNameUnzulaessig : Bool := false
  /-- Z 3: der beantragte Name wird von einer anderen Person rechtmäßig geführt, die ein berechtigtes
      Interesse am Ausschluss hat. -/
  fremdesInteresse : Bool := false
  /-- Z 4: der beantragte Name ist aus mehreren Namen zusammengesetzt. -/
  mehrereNamen : Bool := false
  /-- Z 5: die Änderung führt zu Verwechslungsfähigkeit im Sinn von § 2 Abs 1 Z 6. -/
  verwechslung : Bool := false
  /-- § 3 Abs 2 Z 2: der Antragsteller wünscht aus besonders gewichtigen Gründen einen bestimmten Namen. Ein unbestimmter
      Rechtsbegriff (Wertung), kein Faktum; Voreinstellung offen. -/
  gewichtigeGruende : Wertung := .offen
  /-- Z 6: die Änderung ist dem Wohl einer betroffenen minderjährigen oder nicht entscheidungsfähigen
      Person abträglich. -/
  kindeswohlAbtraeglich : Bool := false
  /-- Z 8: Monate seit der Namensänderung auf eigenen Antrag, falls es eine gab. -/
  monateSeitEigenerAenderung : Option Nat := none
  deriving DecidableEq, Repr

/-- Die Versagungsgründe des § 3 Abs 1 NÄG (Familienname). -/
inductive Versagung where
  | z1 | z2 | z3 | z4 | z5 | z6 | z8
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 3 letzter Halbsatz: gilt nicht in den Fällen des § 2 Abs 1 Z 5 und 7 bis 9. -/
def Grund.ohneFremdesInteresse : Grund → Bool
  | .z5 | .z7 | .z8 | .z9 => true
  | _ => false

/-- § 3 Abs 2 Z 1: Z 4 wird nicht entgegengehalten bei § 2 Abs 1 Z 5, 7 bis 9a. -/
def Grund.mehrereNamenErlaubt : Grund → Bool
  | .z5 | .z7 | .z8 | .z9 | .z9a => true
  | _ => false

/-- § 3 Abs 1 Z 5: gilt für Änderungen nach § 2 Abs 1 Z 1 bis 3, 6, 10 und 11. -/
def Grund.verwechslungRelevant : Grund → Bool
  | .z1 | .z2 | .z3 _ | .z6 | .z10 _ _ | .z11 => true
  | _ => false

/-- § 3 Abs 1 Z 8 letzter Halbsatz: gilt nicht bei § 2 Abs 1 Z 5 bis 9a oder 10a. -/
def Grund.ohneZehnJahresSperre : Grund → Bool
  | .z5 | .z6 | .z7 | .z8 | .z9 | .z9a | .z10a _ => true
  | _ => false

/-- § 3 Abs 1 und 2 NÄG: die Versagungsgründe, die dem Grund `g` bei den Hindernissen `h` entgegenstehen, **unter der Annahme**
    `gewichtig` für die Wertung der besonders gewichtigen Gründe (§ 3 Abs 2 Z 2). Das ist die frühere Bool-Fassung; `versagungen`
    wertet beide Annahmen aus. -/
def versagungenBei (g : Grund) (h : Hindernisse) (gewichtig : Bool) : List Versagung :=
  (if h.umgehung then [Versagung.z1] else []) ++
  (if h.beantragterNameUnzulaessig then [Versagung.z2] else []) ++
  (if h.fremdesInteresse && !g.ohneFremdesInteresse then [Versagung.z3] else []) ++
  (if h.mehrereNamen && !g.mehrereNamenErlaubt then [Versagung.z4] else []) ++
  (if h.verwechslung && g.verwechslungRelevant && !gewichtig then [Versagung.z5] else []) ++
  (if h.kindeswohlAbtraeglich then [Versagung.z6] else []) ++
  (match h.monateSeitEigenerAenderung with
   | some m => if m < 120 && !g.ohneZehnJahresSperre then [Versagung.z8] else []
   | none => [])

/-- § 3 Abs 1 und 2 NÄG: die Versagungsgründe des Grundes `g`, wenn sie feststehen. `none` heißt: Sie hängen an den nicht entschiedenen
    besonders gewichtigen Gründen (§ 3 Abs 2 Z 2): `versagungenBei` mit `true` und `false` unterscheidet sich (nur Z 5). -/
def versagungen (g : Grund) (h : Hindernisse) : Option (List Versagung) :=
  match h.gewichtigeGruende with
  | .ja => some (versagungenBei g h true)
  | .nein => some (versagungenBei g h false)
  | .offen =>
    if versagungenBei g h true = versagungenBei g h false then some (versagungenBei g h true) else none

/-- § 1 Abs 2 bis 4 NÄG: Der Antrag ist richtig eingebracht. Entscheidungsfähige stellen ihn selbst; für
    nicht entscheidungsfähige Minderjährige der Erziehungsberechtigte (Abs 3), für volljährige nicht
    entscheidungsfähige der gesetzliche Vertreter, und nur wenn es zur Wahrung ihres Wohles erforderlich
    ist (Abs 4). -/
def antragRichtig (entscheidungsfaehig minderjaehrig vertreterBringtEin wohlErfordert : Bool) : Bool :=
  if entscheidungsfaehig then !vertreterBringtEin
  else vertreterBringtEin && (minderjaehrig || wohlErfordert)

/-- Der Antrag. -/
structure Antrag where
  zugehoerigkeit : Zugehoerigkeit
  /-- Der Antragsteller ist entscheidungsfähig. -/
  entscheidungsfaehig : Bool := true
  minderjaehrig : Bool := false
  vertreterBringtEin : Bool := false
  wohlErfordert : Bool := false
  /-- Die geltend gemachten Gründe (§ 2 Abs 1). -/
  gruende : List Grund
  hindernisse : Hindernisse := {}

/-- Entscheidung über den Antrag. -/
inductive Entscheidung where
  /-- § 1 Abs 1 erfasst den Antragsteller nicht: nichts entschieden. -/
  | nichtErfasst
  /-- § 1 Abs 2 bis 4: der Antrag ist nicht richtig eingebracht. -/
  | antragFehlerhaft
  /-- Kein Grund nach § 2 Abs 1 liegt vor. -/
  | keinGrund
  /-- Versagt wegen der genannten Versagungsgründe (§ 3) für den ersten vorliegenden Grund. -/
  | versagt (gruende : List Versagung)
  /-- Zu bewilligen (§ 1 Abs 1). -/
  | bewilligen
  /-- Ob die Verwechslungsfähigkeit (§ 3 Abs 1 Z 5) der Bewilligung entgegensteht, hängt an den nicht entschiedenen besonders
      gewichtigen Gründen (§ 3 Abs 2 Z 2): Mit `ja` fällt das Hindernis weg, mit `nein` bleibt es. Weder bewilligt noch versagt. Bewusst
      grob: Wird in beiden Verfeinerungen versagt und unterscheidet sich nur die Liste der Versagungsgründe (zusätzliches Hindernis, auch
      das Kindeswohl, `kindeswohl_keine_bewilligung`), steht das Ergebnis ebenfalls auf `gewichtigeGruendeOffen`: Dass nicht bewilligt wird,
      steht dort fest, die Liste der Gründe nicht. -/
  | gewichtigeGruendeOffen
  deriving DecidableEq, Repr

/-- § 1 Abs 1 NÄG: Entscheidung über den Antrag auf Änderung des Familiennamens unter der Annahme `gewichtig` für die Wertung der
    besonders gewichtigen Gründe (§ 3 Abs 2 Z 2). Bewilligt wird, wenn für einen vorliegenden Grund kein Versagungsgrund besteht
    (Modellannahme 3 im Dateikopf). Das ist die frühere Bool-Fassung; `entscheide` wertet beide Annahmen aus. -/
def entscheideBei (a : Antrag) (gewichtig : Bool) : Entscheidung :=
  if !a.zugehoerigkeit.erfasst then .nichtErfasst
  else if !antragRichtig a.entscheidungsfaehig a.minderjaehrig a.vertreterBringtEin a.wohlErfordert then
    .antragFehlerhaft
  else
    let vorhanden := a.gruende.filter Grund.liegtVor
    match vorhanden.find? (fun g => (versagungenBei g a.hindernisse gewichtig).isEmpty) with
    | some _ => .bewilligen
    | none =>
      match vorhanden with
      | [] => .keinGrund
      | g :: _ => .versagt (versagungenBei g a.hindernisse gewichtig)

/-- § 1 Abs 1 NÄG: Entscheidung über den Antrag auf Änderung des Familiennamens. Ist die Wertung der besonders gewichtigen Gründe
    (§ 3 Abs 2 Z 2) entschieden, gilt `entscheideBei`; ist sie offen, gilt das gemeinsame Ergebnis beider Annahmen, wenn sie gleich
    ausgehen, sonst `gewichtigeGruendeOffen`. Feststehendes schlägt Offenes: Bewilligt ein anderer Grund ohne Hindernis, oder fehlt es
    an der Verwechslungsgefahr, hängt das Ergebnis nicht an der Wertung. -/
def entscheide (a : Antrag) : Entscheidung :=
  match a.hindernisse.gewichtigeGruende with
  | .ja => entscheideBei a true
  | .nein => entscheideBei a false
  | .offen => if entscheideBei a true = entscheideBei a false then entscheideBei a true else .gewichtigeGruendeOffen

/-! ## Sätze -/

/-- § 3 Abs 1 Z 6 hat keine Ausnahme: Das Kindeswohl steht jedem Grund entgegen (bei jeder Annahme über die besonders gewichtigen
    Gründe). -/
theorem kindeswohl_versagt_immer (g : Grund) (b : Bool) :
    Versagung.z6 ∈ versagungenBei g { kindeswohlAbtraeglich := true } b := by
  cases g <;> simp [versagungenBei]

/-- Hilfssatz zu `kindeswohl_keine_bewilligung`: unter jeder Annahme über die besonders gewichtigen Gründe. -/
private theorem kindeswohl_keine_bewilligung_bei (a : Antrag) (g : Grund) (hg : a.gruende = [g])
    (hk : a.hindernisse.kindeswohlAbtraeglich = true) (b : Bool) : entscheideBei a b ≠ .bewilligen := by
  have hv : Versagung.z6 ∈ versagungenBei g a.hindernisse b := by
    cases g <;> simp [versagungenBei, hk]
  have hne : (versagungenBei g a.hindernisse b).isEmpty = false := by
    cases hl : versagungenBei g a.hindernisse b with
    | nil => rw [hl] at hv; cases hv
    | cons _ _ => rfl
  have hne' : (versagungenBei g a.hindernisse b) ≠ [] := by
    intro h0; rw [h0] at hv; cases hv
  intro h
  unfold entscheideBei at h
  simp only [hg, List.filter] at h
  cases hlv : g.liegtVor <;> simp only [hlv] at h <;>
    (repeat' split at h) <;> simp_all

/-- Ist die Änderung dem Wohl einer Betroffenen abträglich, wird nie bewilligt (bei einem einzelnen
    geltend gemachten Grund, sonst gilt es für jeden Grund einzeln), auch bei offenen besonders gewichtigen Gründen. -/
theorem kindeswohl_keine_bewilligung (a : Antrag) (g : Grund) (hg : a.gruende = [g])
    (hk : a.hindernisse.kindeswohlAbtraeglich = true) : entscheide a ≠ .bewilligen := by
  have h1 := kindeswohl_keine_bewilligung_bei a g hg hk true
  have h2 := kindeswohl_keine_bewilligung_bei a g hg hk false
  cases hw : a.hindernisse.gewichtigeGruende <;> simp only [entscheide, hw]
  · exact h1
  · exact h2
  · split
    · exact h1
    · simp

/-- Ohne Hindernis ist jeder vorliegende Grund genug (Abs 1): richtig eingebrachter Antrag eines
    erfassten Antragstellers mit einem vorliegenden Grund wird bewilligt (auch bei offenen besonders gewichtigen Gründen,
    denn ohne Hindernis spielen sie keine Rolle). -/
theorem ohne_hindernis_bewilligt (g : Grund) (z : Zugehoerigkeit) (hz : z.erfasst = true)
    (hg : g.liegtVor = true) :
    entscheide { zugehoerigkeit := z, gruende := [g] } = .bewilligen := by
  cases z <;> simp [Zugehoerigkeit.erfasst] at hz <;>
    simp [entscheide, entscheideBei, Zugehoerigkeit.erfasst, antragRichtig, hg, versagungenBei, List.filter]

/-- § 3 Abs 1 Z 8 letzter Halbsatz: Die Zehn-Jahres-Sperre gilt nicht bei einem früher zu Recht geführten
    Namen (§ 2 Abs 1 Z 5). -/
theorem sperre_nicht_bei_frueherem_namen (m : Nat) :
    versagungen .z5 { monateSeitEigenerAenderung := some m } = some [] := by
  simp [versagungen, versagungenBei, Grund.ohneZehnJahresSperre]

/-- § 3 Abs 1 Z 8: Beim Wunschnamen (Z 11) sperrt eine eigene Änderung vor weniger als zehn Jahren. -/
theorem sperre_bei_wunschname (m : Nat) (hm : m < 120) :
    versagungen .z11 { monateSeitEigenerAenderung := some m } = some [Versagung.z8] := by
  simp [versagungen, versagungenBei, Grund.ohneZehnJahresSperre, hm]

/-- § 3 Abs 2 Z 1: Ein zusammengesetzter Name ist bei Rückkehr zum früheren Namen oder bei Ehe- und
    Kindesnamen kein Hindernis. -/
theorem mehrere_namen_ausnahme (g : Grund) (hg : g.mehrereNamenErlaubt = true) :
    versagungen g { mehrereNamen := true } = some [] := by
  cases g <;> simp [Grund.mehrereNamenErlaubt] at hg <;> simp [versagungen, versagungenBei, Grund.mehrereNamenErlaubt]

/-- § 3 Abs 1 Z 4: Beim Wunschnamen (Z 11) wird ein zusammengesetzter Name versagt. -/
theorem mehrere_namen_wunsch_versagt :
    versagungen .z11 { mehrereNamen := true } = some [Versagung.z4] := by
  simp [versagungen, versagungenBei, Grund.mehrereNamenErlaubt]

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `entscheide`) -/

/-- Eine Staatsbürgerin mit lächerlichem Namen, kein Hindernis: bewilligen. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z1] } = .bewilligen := by decide

/-- Nicht erfasst: ausländische Person ohne Inlandsbezug. -/
example : entscheide { zugehoerigkeit := .nichtErfasst, gruende := [.z11] } = .nichtErfasst := by decide

/-- Fehlerhaft: Entscheidungsfähiger Antragsteller, aber ein Vertreter bringt den Antrag ein. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, vertreterBringtEin := true, gruende := [.z11] } =
    .antragFehlerhaft := by decide

/-- Kein Grund: Z 3 nach mehr als zwei Jahren. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z3 30] } = .keinGrund := by decide

/-- Versagt: Wunschname mit zusammengesetztem Namen. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11], hindernisse := { mehrereNamen := true } } = .versagt [Versagung.z4] := by decide

/-- Dasselbe Hindernis bei Rückkehr zum früheren Namen: bewilligen. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z5], hindernisse := { mehrereNamen := true } } = .bewilligen := by decide

/-- Mehrere Gründe: Z 11 scheitert an der Sperre, Z 5 nicht. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11, .z5], hindernisse := { monateSeitEigenerAenderung := some 60 } } = .bewilligen := by decide

/-- Nach elf Jahren ist die Sperre abgelaufen. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11], hindernisse := { monateSeitEigenerAenderung := some 132 } } = .bewilligen := by decide

/-- Kindeswohl abträglich: versagt. -/
example : entscheide { zugehoerigkeit := .staatsbuerger, minderjaehrig := true, entscheidungsfaehig := false, vertreterBringtEin := true, gruende := [.z9], hindernisse := { kindeswohlAbtraeglich := true } } =
    .versagt [Versagung.z6] := by decide

/-- Verwechslung bei Z 11 versagt, mit besonders gewichtigen Gründen zulässig (§ 3 Abs 2 Z 2). -/
example : versagungen .z11 { verwechslung := true, gewichtigeGruende := .nein } = some [Versagung.z5] := by decide
example : versagungen .z11 { verwechslung := true, gewichtigeGruende := .ja } = some [] := by decide
example : versagungen .z11 { verwechslung := true } = none := by decide

/-- Opfer: Z 10a mit Glaubhaftmachung liegt vor, ohne nicht. -/
example : (Grund.z10a true).liegtVor = true ∧ (Grund.z10a false).liegtVor = false := by decide

/-- Nicht entscheidungsfähige Volljährige: gesetzlicher Vertreter, aber nur bei Erforderlichkeit. -/
example : antragRichtig false false true true = true := by decide
example : antragRichtig false false true false = false := by decide
example : antragRichtig false true true false = true := by decide

/-! ## Offene Wertung: besonders gewichtige Gründe (§ 3 Abs 2 Z 2) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `entscheide` wie die frühere Bool-Fassung
    (`gewichtigeGruende : Bool`, `ja` als `true`). -/
theorem entscheide_wie_bisher (a : Antrag) (h : a.hindernisse.gewichtigeGruende ≠ .offen) :
    entscheide a = entscheideBei a (decide (a.hindernisse.gewichtigeGruende = .ja)) := by
  cases hw : a.hindernisse.gewichtigeGruende <;> simp [entscheide, hw] at h ⊢

/-- **Satz (feststehend schlägt offen):** Gehen beide Annahmen über die besonders gewichtigen Gründe gleich aus (ohne Verwechslungsgefahr,
    oder ein anderer Grund bewilligt ohne Hindernis, oder ein anderes Hindernis versagt gleich), ist das Ergebnis dieses gemeinsame, auch
    bei offener Wertung. Ohne Verwechslungsgefahr (`verwechslung = false`) spielt die Wertung nie eine Rolle. -/
theorem entscheide_feststehend_schlaegt_offen (a : Antrag) :
    (entscheideBei a true = entscheideBei a false → entscheide a = entscheideBei a true) ∧
    (a.hindernisse.verwechslung = false → entscheideBei a true = entscheideBei a false) := by
  refine ⟨fun heq => ?_, fun hv => ?_⟩
  · cases hw : a.hindernisse.gewichtigeGruende <;> simp [entscheide, hw, heq]
  · unfold entscheideBei
    simp [versagungenBei, hv]

/-- Der Antrag als Eingabe: `a'` verfeinert `a`, wenn es sich nur in der Wertung `hindernisse.gewichtigeGruende` unterscheidet und
    diese verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Antrag :=
  ⟨fun a a' => ∃ w, a' = { a with hindernisse := { a.hindernisse with gewichtigeGruende := w } } ∧
      Wertung.Verfeinert a.hindernisse.gewichtigeGruende w,
   fun a => a.hindernisse.gewichtigeGruende ≠ .offen⟩

/-- Die Entscheidung als flacher Ergebnistyp mit dem Offen-Ausgang `Entscheidung.gewichtigeGruendeOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Entscheidung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Entscheidung.gewichtigeGruendeOffen

/-- Hilfssatz: Unter jeder Annahme ist die Entscheidung nie offen. -/
private theorem entscheideBei_ne_offen (a : Antrag) (b : Bool) : entscheideBei a b ≠ .gewichtigeGruendeOffen := by
  unfold entscheideBei
  split
  · simp
  · split
    · simp
    · dsimp only
      generalize List.find? (fun g => (versagungenBei g a.hindernisse b).isEmpty) (a.gruende.filter Grund.liegtVor) = r
      generalize a.gruende.filter Grund.liegtVor = l
      cases r <;> cases l <;> simp

/-- **Satz (Monotonie, `entscheide`, Schnittstelle):** Entscheidet man die besonders gewichtigen Gründe, verfeinert sich die
    Entscheidung: `gewichtigeGruendeOffen` darf sich entscheiden, Entschiedenes bleibt (`Monoton.bestimmt_bleibt`). -/
theorem entscheide_monoton : Grundlagen.WertungSchnittstelle.Monoton entscheide := by
  rintro a _ ⟨w, rfl, hw⟩
  have hP : ∀ b, entscheideBei { a with hindernisse := { a.hindernisse with gewichtigeGruende := w } } b =
      entscheideBei a b := fun b => rfl
  show entscheide a = .gewichtigeGruendeOffen ∨
    entscheide a = entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := w } }
  rcases hw with h | h
  · by_cases heq : entscheideBei a true = entscheideBei a false
    · right
      have e1 : entscheide a = entscheideBei a true := by simp [entscheide, h, heq]
      rw [e1]
      cases w <;> simp [entscheide, hP, heq]
    · left
      simp [entscheide, h, heq]
  · right
    simp [entscheide, h, hP]

/-- **Satz (Exaktheit, `entscheide`, Schnittstelle):** Ist die Entscheidung `gewichtigeGruendeOffen`, gibt es zwei Verfeinerungen der
    Wertung mit entschiedenen, verschiedenen Entscheidungen: mit `ja` gilt `entscheideBei … true`, mit `nein` `entscheideBei … false`, und
    beide unterscheiden sich. -/
theorem entscheide_exakt : Grundlagen.WertungSchnittstelle.Exakt entscheide := by
  intro a ho
  have ho' : entscheide a = .gewichtigeGruendeOffen := Decidable.of_not_not ho
  have hG : a.hindernisse.gewichtigeGruende = .offen := by
    cases hw : a.hindernisse.gewichtigeGruende
    · simp [entscheide, hw] at ho'; exact absurd ho' (entscheideBei_ne_offen a true)
    · simp [entscheide, hw] at ho'; exact absurd ho' (entscheideBei_ne_offen a false)
    · rfl
  have hne : entscheideBei a true ≠ entscheideBei a false := by
    intro heq
    simp [entscheide, hG, heq] at ho'
    exact entscheideBei_ne_offen a false ho'
  have e1 : entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .ja } } = entscheideBei a true := rfl
  have e2 : entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .nein } } = entscheideBei a false := rfl
  refine ⟨{ a with hindernisse := { a.hindernisse with gewichtigeGruende := .ja } },
    { a with hindernisse := { a.hindernisse with gewichtigeGruende := .nein } },
    ⟨.ja, rfl, hG ▸ Wertung.offen_verfeinert _⟩, ⟨.nein, rfl, hG ▸ Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .ja } } ≠ .gewichtigeGruendeOffen
    rw [e1]; exact entscheideBei_ne_offen a true
  · show entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .nein } } ≠ .gewichtigeGruendeOffen
    rw [e2]; exact entscheideBei_ne_offen a false
  · show ¬ (entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .ja } } = .gewichtigeGruendeOffen ∨
      entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .ja } } =
        entscheide { a with hindernisse := { a.hindernisse with gewichtigeGruende := .nein } })
    rw [e1, e2]
    rintro (h | h)
    · exact entscheideBei_ne_offen a true h
    · exact hne h

/-- **Satz (Monotonie und Exaktheit zusammen):** `entscheide` ist monoton und exakt; die Entscheidung ist also offen genau dann, wenn
    zwei Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem entscheide_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton entscheide ∧ Grundlagen.WertungSchnittstelle.Exakt entscheide :=
  ⟨entscheide_monoton, entscheide_exakt⟩

/-- **Satz (Vollständigkeit, `entscheide`, Schnittstelle):** Ist die Wertung entschieden, ist die Entscheidung nie
    `gewichtigeGruendeOffen`. -/
theorem entscheide_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig entscheide :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro a _ ha ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw ha])
    entscheide_exakt

/-- **Beispiel (offene Wertung, AP 209c):** Bei Verwechslungsgefahr (Z 11) und der Voreinstellung (besonders gewichtige Gründe
    offen) ist die Entscheidung offen; mit `nein` wird versagt (Z 5), mit `ja` bewilligt. Ohne Verwechslungsgefahr spielt die Wertung
    keine Rolle; ein anderer Grund, für den Z 5 nicht gilt (Z 5, früherer Name), bewilligt auch bei offener Wertung. Bei einem
    zusätzlichen Hindernis (mehrere Namen) ist das Ergebnis offen, obwohl in beiden Fällen versagt wird: Die Liste der Versagungsgründe
    unterscheidet sich (grobe Stelle, siehe Dateikopf). -/
theorem entscheide_offen_beispiele :
    ({} : Hindernisse).gewichtigeGruende = .offen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11], hindernisse := { verwechslung := true } }
      = .gewichtigeGruendeOffen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, gewichtigeGruende := .nein } } = .versagt [Versagung.z5] ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, gewichtigeGruende := .ja } } = .bewilligen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11], hindernisse := {} } = .bewilligen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11, .z5], hindernisse := { verwechslung := true } }
      = .bewilligen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z5], hindernisse := { verwechslung := true } }
      = .bewilligen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, mehrereNamen := true } } = .gewichtigeGruendeOffen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, mehrereNamen := true, gewichtigeGruende := .ja } }
      = .versagt [Versagung.z4] ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, mehrereNamen := true, gewichtigeGruende := .nein } }
      = .versagt [Versagung.z4, Versagung.z5] ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { verwechslung := true, kindeswohlAbtraeglich := true } } = .gewichtigeGruendeOffen := by
  decide

end AustrianLawLean.NAeG.Namensaenderung
