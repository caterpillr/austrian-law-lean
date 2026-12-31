import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Maßnahmen für Anlagen und Verkehr mit Ausnahmen (§§ 25, 26, 27, 31, 48, 55 Abs 3 Satz 2)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 25 (`NOR40283369`), § 26 (`NOR40283370`), § 27 (`NOR40283371`), § 31 (`NOR40283375`), § 48 (`NOR40283392`), § 55 (`NOR40283399`). In Kraft seit 29. Dezember 2026.

Zitate:
* **§ 25 Abs 1 Satz 1:** „Maßnahmen gemäß den §§ 26, 27, 29 und 30 sind auf Grundlage eines Luftqualitätsplans gemäß dem 5. Abschnitt vom Landeshauptmann oder Bundesminister für Land- und Forstwirtschaft, Klima- und Umweltschutz, Regionen und Wasserwirtschaft, sofern dieser gemäß § 20 Abs. 1 zuständig ist, entsprechend dem im Luftqualitätsplan angeführten Zeitplan mit Verordnung anzuordnen.“
* **§ 26 Abs 1:** „Für Anlagen oder Anlagenkategorien gemäß § 2 Abs. 40 können, ausgenommen bei Anlagen, die innerhalb von fünf Jahren vor dem Inkrafttreten der Anordnungen gemäß § 25 nach dem Stand der Luftreinhaltetechnik genehmigt oder saniert worden sind, folgende Maßnahmen angeordnet werden:“ Z 1: Begrenzung der Emission nach dem Stand der Technik; Z 2: „andere emissionsmindernde Maßnahmen, einschließlich solcher, die über den geltenden Stand der Technik (§ 2 Abs. 8 Z 1 AWG 2002) oder die anzuwendenden Verwaltungsvorschriften hinausgehen, wenn und soweit dies nach Ausschöpfen der Maßnahmen in Z 1 zur Verhinderung des Überschreitens eines in der Anlage 1 festgelegten Immissionsgrenzwertes erforderlich ist.“ **Abs 2** nimmt Anlagen aus, die dem gesetzlich oder behördlich festgelegten Stand der Luftreinhaltetechnik entsprechen oder sich wiederkehrend anpassen müssen; **Abs 3:** „Abs. 2 gilt nicht für Anlagen, für die der Stand der Technik in einem Bundesgesetz oder einer Verordnung festgelegt ist, deren Kundmachung zum Zeitpunkt der Anordnung einer Maßnahme gemäß § 25 länger als zehn Jahre zurückliegt, es zu wesentlichen Änderungen des Standes der Technik gekommen ist und soweit diese Anlagen in den letzten zehn Jahren nicht an den zum Zeitpunkt der Sanierung oder Genehmigung der Anlage aktuellen und geänderten Stand der Technik vollständig angepasst oder nach einem solchen genehmigt wurden.“ **Abs 4:** „Maßnahmen gemäß Abs. 1 dürfen den ordnungsgemäßen Flugbetrieb auf Flugplätzen, für die Betriebspflicht besteht, nicht gefährden.“
* **§ 27 Abs 1 Satz 1 und 3:** „Für Kraftfahrzeuge im Sinne des § 2 Z 1 KFG 1967 oder für bestimmte Gruppen von Kraftfahrzeugen können Geschwindigkeitsbeschränkungen und zeitliche und räumliche Beschränkungen des Verkehrs angeordnet werden.“ „Diese Beschränkungen auf Autobahnen oder Schnellstraßen können für bis zu drei Monate angeordnet werden.“ **Satz 4:** „Darüber hinaus ist, ausgenommen bei Verordnungen gemäß Abs. 9, das Einvernehmen mit dem Bundesminister für Innovation, Mobilität und Infrastruktur herzustellen.“
* **§ 27 Abs 2 (Einleitung, Z 1 bis 8):** „Zeitliche und räumliche Beschränkungen sind nicht anzuwenden auf“ 1. „die in den §§ 26, 26a Abs. 1 und 4 und § 27 der Straßenverkehrsordnung 1960 (StVO 1960), BGBl. Nr. 159/1960, genannten Einsatzfahrzeuge, Fahrzeuge im öffentlichen Dienst, Fahrzeuge des Straßendienstes, der Müllabfuhr und der Kanalwartung in Ausübung ihres Dienstes,“ 2. „Fahrten mit Kraftfahrzeugen, deren Abgaswerte gemäß § 1d Abs. 1 Kraftfahrgesetz-Durchführungsverordnung 1967 (KDV 1967) zumindest der Euroklasse VI oder 6 entsprechen,“ a) „zur überwiegenden Aufrechterhaltung der unternehmerischen Versorgung mit zur Befriedigung der notwendigen Bedürfnisse des täglichen Lebens dienenden verderblichen Waren oder zum überwiegenden Transport leicht verderblicher Lebensmittel mit einer Haltbarkeit von nur wenigen Tagen,“ b) „zur Aufrechterhaltung dringender medizinischer Versorgung oder“ c) „zum ausschließlichen Transport periodischer Druckwerke,“ „wobei der Nachweis der Euroklasse bei Kraftfahrzeugen der Klasse M und N im Sinne des KFG 1967 durch eine Kennzeichnung des Kraftfahrzeugs nach Maßgabe einer Verordnung gemäß § 28 zu erfolgen hat und in anderen Kraftfahrzeugen ein Dokument zum Nachweis der Euroklasse mitzuführen ist,“ 3. „Kraftfahrzeuge, die der Versorgung mit mobilen Hilfsdiensten dienen,“ 4. Kraftfahrzeuge mit „ein im Einzelfall zu prüfendes überwiegendes öffentliches Interesse“, gekennzeichnet, „sofern nicht in einer Verordnung gemäß § 25 für Straßenbenützung der betreffenden Art nach Abwägung der Interessen die Erteilung von Ausnahmegenehmigungen für bestimmte Gruppen von Kraftfahrzeugen wegen ihres wesentlichen Emissionsbeitrages ausgeschlossen wird,“ 5. „Kraftfahrzeuge der Land- und Forstwirtschaft in Ausübung einer land- oder forstwirtschaftlichen Haupttätigkeit,“ 6. „Kraftfahrzeuge mit ausschließlich elektrischem Antrieb sowie Kraftfahrzeuge mit Wasserstoff-Brennstoffzellentechnologie,“ 7. „Kraftfahrzeuge, die zur Aufrechterhaltung des ordnungsgemäßen Betriebs auf Flugplätzen, für die Betriebspflicht besteht, erforderlich sind,“ 8. „Fahrzeuge, die von Inhabern eines Ausweises gemäß § 29b StVO 1960 selbst gelenkt oder als Mitfahrer benutzt werden.“
* **§ 27 Abs 3:** „Geschwindigkeitsbeschränkungen sind nicht anzuwenden auf“ 1. „Einsatzfahrzeuge gemäß § 2 Abs. 1 Z 25 StVO 1960 und Fahrzeuge des öffentlichen Sicherheitsdienstes bei Fahrten, die für die ordnungsgemäße Ausübung des Dienstes erforderlich sind,“ 2. „Kraftfahrzeuge mit ausschließlich elektrischem Antrieb oder mit Wasserstoff-Brennstoffzellentechnologie, die gemäß § 49 Abs. 4 Z 5 KFG 1967 gekennzeichnet sind und auf Autobahnen oder Schnellstraßen betrieben werden, sofern darauf gemäß den Bestimmungen des Abs. 8 mittels Hinweisschildern ausreichend aufmerksam gemacht wird.“ **Abs 4:** „Weitere Ausnahmen von zeitlichen und räumlichen Beschränkungen oder Geschwindigkeitsbeschränkungen aufgrund anderer überwiegender öffentlicher Interessen können vom Landeshauptmann festgelegt werden.“ **Abs 5 Satz 6:** „Die Ausnahme ist von der Behörde einmalig befristet für höchstens 36 Monate ab Erteilung der Ausnahme für den oder die Teile des von der Überschreitung einer Luftqualitätsnorm betroffenen Gebiets, für den das Vorliegen eines überwiegenden öffentlichen Interesses nachgewiesen wird, zu gewähren.“
* **§ 48:** „Maßnahmen gemäß den §§ 26, 27, 29 und 30 sind auf spezifisch militärisches Gerät, auf spezifisch militärische Bauten und Anlagen sowie auf Vorhaben, die bei Einsätzen des Bundesheeres gemäß § 2 Abs. 1 lit. a bis c des Wehrgesetzes 2001, BGBl. I Nr. 146, und bei der unmittelbaren Vorbereitung solcher Einsätze zwingend erforderlich sind, nicht anzuwenden.“
* **§ 55 Abs 3 Satz 2:** „Abweichend von § 25 Abs. 1 können Maßnahmen gemäß den §§ 26, 27, 29 und 30 bis zur Erstellung eines Luftqualitätsplans gemäß § 16 auf Grundlage eines Programms gemäß § 9a IG-L in der Fassung BGBl. I Nr. 73/2018 mit Verordnung angeordnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zum neuen Gesetz ist keine Entscheidung ausgewertet.

## Spannungen

### Alte Verordnung und neue Ausnahmen
**Art:** Ergänzung.
**Wortlaut:** § 55 Abs 2 lässt die Verordnungen des Landeshauptmanns auf Grund des alten IG-L weiter gelten, § 27 Abs 2 nennt Ausnahmen für Beschränkungen nach dem neuen Gesetz und § 14 Abs 2 alt ist außer Kraft (§ 54 Abs 2). Welche Ausnahmen bei den alten Verordnungen gelten, sagt der Text nicht.
**Rechtsprechung:** Keine zum neuen Gesetz ausgewertet.
**Modell:** `IGL2027.Massnahmen.ausgenommenFahrverbot` gibt bei alten Verordnungen die Antwort, wenn altes und neues Recht übereinstimmen, sonst `offen`.

**Weitere Wortlautfragen:**
* § 25 Abs 1 verlangt für die Maßnahmen nach § 27 einen Luftqualitätsplan; § 27 Abs 9 ermächtigt den Landeshauptmann zu Geschwindigkeitsbeschränkungen über Verkehrsbeeinflussungsanlagen ‚für den Fall zu erwartender Überschreitungen‘, ohne den Plan zu erwähnen. Ob Abs 9 einen Plan voraussetzt, sagt der Text nicht.
* Die Euroklassen-Ausnahme verlangt den Nachweis durch Kennzeichnung oder Dokument. Ob ohne Nachweis die Ausnahme entfällt oder nur der Nachweis fehlt (§ 45 Abs 1 Z 4 bestraft auch die fehlende Kennzeichnung), ist offen; das Modell gibt dann `offen`.

## Befunde

* **Ein Elektroauto ist von Fahrverboten ausgenommen, vom Tempolimit nur auf Autobahnen und Schnellstraßen mit Kennzeichnung und Hinweisschildern (`igl27_elektroauto`).**
* **Die Ausnahme für verderbliche Waren, Arzneien und Zeitungen gibt es nur für Fahrzeuge ab Euroklasse VI (`igl27_versorgungsfahrten`).**
* **Beim Fahrverbot nennt § 27 Abs 2 den Plug-in-Hybrid (mindestens 50 km elektrisch) und das Methangasfahrzeug nicht mehr, auch nicht den Werkverkehr und die Berufsfahrzeuge (`igl27_altverordnung_ausnahmen`, siehe `IGL.Fahrverbot`).** Die Ausnahmen vom Tempolimit sind im Wesentlichen gleich geblieben (§ 14 Abs 2a alt, § 27 Abs 3 neu).

**Annahmen:** (1) Ob ein Fahrzeug unter Z 1 fällt, ob die Fahrt dienstlich ist, das Einzelfallinteresse festgestellt ist und die übrigen Merkmale sind Eingaben. (2) ‚Innerhalb von fünf Jahren vor dem Inkrafttreten‘: Eine Genehmigung genau fünf Jahre vor dem Inkrafttreten liegt noch innerhalb. (3) ‚Höchstens 36 Monate ab Erteilung‘ endet kalendermäßig ohne Verschiebung. (4) Bei alten Verordnungen wird die Ausnahme nach dem alten Recht aus `altAusnahme` abgeleitet; abweichende Ausnahmen im Wortlaut der einzelnen Verordnung sind über `lhAusnahme` anzugeben.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 112 gültige Mutanten, 110 getötet; die beiden überlebenden sind ohne Wirkung (gleichwertige Zweige in `ausgenommenFahrverbot`, ein Merkmal im Beispiel `altAnlage`).

## Nicht modelliert

* Verordnungsverfahren und Kundmachung (§ 25 Abs 2 bis 4, § 27 Abs 1 Satz 2, Abs 6 bis 8, 10 bis 12), die Zwangsmaßnahmen und die Überwachung (§ 27 Abs 13, 14, § 35), die Antragsprüfung der Bezirksverwaltungsbehörde (§ 27 Abs 5 im Übrigen), die Abgasklassen-Kennzeichnung (§ 28), Stoffe und Verbrennen (§§ 29, 30), die abweichenden Maßnahmen im Einzelfall (§ 31 Abs 3 ist gerechnet, § 31 Abs 1, 2 und 4 sind Zuständigkeiten), § 26 Abs 5 (Verordnung für mobile Geräte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 27, 31, 48, 55 Abs 3 IG-L 2027 | `igl27_elektroauto`, `igl27_versorgungsfahrten`, `igl27_speed_ausnahmen`, `igl27_anlagen_ausnahme`

namespace AustrianLawLean.IGL2027.Massnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 25 Abs 1 und § 55 Abs 3 Satz 2: Ist eine Grundlage für eine Maßnahmenverordnung nach den §§ 26, 27, 29 oder 30 vorhanden? Ein Luftqualitätsplan oder, bis zu dessen Erstellung, ein Programm nach § 9a IG-L alt. Für Verordnungen nach § 27 Abs 9 lässt der Text das offen.

@key p25/abs1/satz1
@key p55/abs3/satz2 -/
def verordnungsGrundlage (luftqualitaetsplan programm9a verkehrsbeeinflussungAbs9 : Bool) : Wertung :=
  if luftqualitaetsplan || programm9a then .ja
  else if verkehrsbeeinflussungAbs9 then .offen
  else .nein

/-- § 25 Abs 1 Satz 2: Darf eine Maßnahme über den Luftqualitätsplan hinaus angeordnet werden? Nicht im Widerspruch zum Plan und nicht unverhältnismäßig eingreifend.

@key p25/abs1/satz2 -/
def ueberPlanHinaus (widerspricht unverhaeltnismaessig : Wertung) : Wertung := widerspricht.nicht.und unverhaeltnismaessig.nicht

/-- § 27 Abs 5: Ist das Fahrzeug nach Abs 2 Z 4 zu kennzeichnen? Überwiegendes öffentliches Interesse und glaubhaft gemacht, dass die Fahrt nicht anders vermeidbar ist; sonst wird der Antrag mit Bescheid abgelehnt. Schließt die Verordnung die Gruppe aus (Abs 2 Z 4), gibt es die Ausnahme nicht.

@key p27/abs5/satz1
@key p27/abs5/satz4
@key p27/abs5/satz5
@key p27/abs5/satz7 -/
def einzelfallKennzeichnung (interesse unvermeidbar : Wertung) (gruppeAusgeschlossen : Bool) : Wertung :=
  if gruppeAusgeschlossen then .nein else interesse.und unvermeidbar

/-- Die Behörde, die eine angeordnete Maßnahme vollzieht. -/
inductive Vollzug where
  /-- Die nach den Verwaltungsvorschriften zuständige Behörde. -/
  | fachbehoerde
  | bezirksverwaltungsbehoerde
  | landeshauptmann
  deriving DecidableEq, Repr

/-- § 31 Abs 1 und 2: unmittelbare Bundesverwaltung → Bezirksverwaltungsbehörde; mehrere Zuständigkeiten → Bezirksverwaltungsbehörde, mit Zuständigkeit auch des Landeshauptmanns dieser; sonst die Fachbehörde.

@key p31/abs1
@key p31/abs2 -/
def vollzugsbehoerde (unmittelbareBundesverwaltung mehrereZustaendig landeshauptmannDabei : Bool) : Vollzug :=
  if unmittelbareBundesverwaltung then .bezirksverwaltungsbehoerde
  else if mehrereZustaendig then (if landeshauptmannDabei then .landeshauptmann else .bezirksverwaltungsbehoerde)
  else .fachbehoerde

/-- Welche Maßnahme nach § 26 Abs 1. -/
inductive Anlagenmassnahme where
  /-- Z 1: Emissionsbegrenzung nach dem Stand der Technik. -/
  | standDerTechnik
  /-- Z 2: darüber hinaus, nach Ausschöpfen der Z 1. -/
  | darueberHinaus
  deriving DecidableEq, Repr

/-- Die Lage der Anlage. -/
structure Anlage where
  /-- Tag der Genehmigung oder Sanierung nach dem Stand der Luftreinhaltetechnik, falls es eine gab. -/
  genehmigtOderSaniert : Option Datum
  /-- Entspricht die Anlage dem in Gesetz, Verordnung oder Bescheid festgelegten Stand der Technik oder muss sie sich wiederkehrend anpassen (Abs 2)? -/
  standEingehalten : Wertung
  /-- Abs 3: Stand in Bundesgesetz oder Verordnung, Kundmachung länger als zehn Jahre her, wesentliche Änderungen, in zehn Jahren nicht vollständig angepasst? -/
  standVeraltet : Wertung
  deriving DecidableEq, Repr

/-- § 26 Abs 1 bis 4: Kommt die Maßnahme in Betracht (`ja`), ist sie ausgeschlossen (`nein`) oder offen? `ausschoepfungUndErforderlich`: die Voraussetzung der Z 2. `gefaehrdetFlugbetrieb`: Abs 4. `inkraft` ist der Tag des Inkrafttretens der Anordnung.

@key p26/abs1/satz1
@key p26/abs1/z1
@key p26/abs1/z2
@key p26/abs2
@key p26/abs3
@key p26/abs4 -/
def anlagenmassnahme (a : Anlage) (inkraft : Datum) (m : Anlagenmassnahme) (ausschoepfungUndErforderlich gefaehrdetFlugbetrieb : Wertung) : Wertung :=
  let neu : Wertung :=
    match a.genehmigtOderSaniert with
    | some g => Wertung.ofBool (Datum.le g inkraft && Datum.le inkraft (Datum.plusJahre g 5))
    | none => .nein
  let befreit : Wertung := neu.oder (a.standEingehalten.und a.standVeraltet.nicht)
  let art : Wertung := match m with
    | .standDerTechnik => .ja
    | .darueberHinaus => ausschoepfungUndErforderlich
  (befreit.nicht.und art).und gefaehrdetFlugbetrieb.nicht

/-- § 31 Abs 3: Abweichende Maßnahmen im Einzelfall auf Antrag, wenn gleichwertige Emissionsminderung erreicht wird.

@key p31/abs3 -/
def abweichungZulassbar (antrag : Bool) (gleichwertig : Wertung) : Wertung :=
  if antrag then gleichwertig else .nein

/-- Auf welcher Grundlage die Beschränkung beruht. -/
inductive Grundlage where
  /-- Verordnung nach § 25 des IG-L 2027. -/
  | verordnung25
  /-- Verordnung des Landeshauptmanns auf Grund des alten IG-L, die nach § 55 Abs 2 weiter gilt. -/
  | altverordnung
  deriving DecidableEq, Repr

/-- Zweck der Fahrt für § 27 Abs 2 Z 2. -/
inductive Zweck where
  | verderblicheWaren
  | medizinischeVersorgung
  | druckwerke
  | sonstiger
  deriving DecidableEq, Repr

/-- Eine Fahrt mit einem Kraftfahrzeug und ihre Merkmale. -/
structure Fahrt where
  /-- Z 1: Einsatzfahrzeug, Fahrzeug im öffentlichen Dienst, Straßendienst, Müllabfuhr oder Kanalwartung in Ausübung des Dienstes. -/
  dienstfahrt : Bool
  /-- Abgaswerte mindestens Euroklasse VI oder 6. -/
  euro6 : Bool
  zweck : Zweck
  /-- Nachweis der Euroklasse durch Kennzeichnung oder mitgeführtes Dokument. -/
  nachweis : Bool
  /-- Z 3: Versorgung mit mobilen Hilfsdiensten. -/
  hilfsdienst : Bool
  /-- Z 4: überwiegendes öffentliches Interesse im Einzelfall festgestellt und Kennzeichnung angebracht. -/
  einzelfallGekennzeichnet : Bool
  /-- Z 4: Die Verordnung schließt Ausnahmen für diese Gruppe wegen ihres Emissionsbeitrags aus. -/
  gruppeAusgeschlossen : Bool
  /-- Z 5: Land- und Forstwirtschaft in Ausübung der Haupttätigkeit. -/
  landForstHaupttaetigkeit : Bool
  /-- Z 6 und Abs 3 Z 2: ausschließlich elektrischer Antrieb oder Wasserstoff-Brennstoffzelle. -/
  elektroOderWasserstoff : Bool
  /-- Z 7: für den Betrieb eines Flugplatzes mit Betriebspflicht erforderlich. -/
  flugplatz : Bool
  /-- Z 8: Inhaber eines Ausweises nach § 29b StVO lenkt selbst oder fährt mit. -/
  ausweis29b : Bool
  /-- Abs 3 Z 1: Einsatzfahrzeug nach § 2 Abs 1 Z 25 StVO oder Sicherheitsdienst auf erforderlicher Dienstfahrt. -/
  einsatzfahrtTempo : Bool
  /-- Abs 3 Z 2: Kennzeichnung nach § 49 Abs 4 Z 5 KFG. -/
  elektroKennzeichen : Bool
  /-- Autobahn oder Schnellstraße. -/
  autobahn : Bool
  /-- Ausreichende Hinweisschilder nach Abs 8. -/
  hinweisschilder : Bool
  /-- Abs 4: vom Landeshauptmann festgelegte weitere Ausnahme erfüllt? -/
  lhAusnahme : Wertung
  /-- Nur altes Recht (§ 14 Abs 2 Z 5 IG-L): monovalenter Methangasantrieb oder Plug-in-Hybrid mit mindestens 50 km elektrischer Reichweite. -/
  methanOderPluginHybrid : Bool
  /-- Nur altes Recht (§ 14 Abs 2 Z 4 und 6 IG-L): gekennzeichneter Werkverkehr kleiner Unternehmen oder eines der Berufsfahrzeuge ab Euroklasse 5, mit allen dortigen Voraussetzungen. -/
  werkverkehrOderBerufsfahrzeug : Bool
  /-- § 48: spezifisch militärisches Gerät oder für Einsätze zwingend erforderlich? -/
  militaerisch : Wertung
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Z 2 ohne die übrigen Ausnahmen: `ja`, `nein` oder (ohne Nachweis) offen.

@key p27/abs2/z2/satz1
@key p27/abs2/z2/lita
@key p27/abs2/z2/litb
@key p27/abs2/z2/litc
@key p27/abs2/z2/s1 -/
def versorgungsfahrt (f : Fahrt) : Wertung :=
  if f.euro6 && f.zweck != .sonstiger then (if f.nachweis then .ja else .offen) else .nein

/-- Zeitliche und räumliche Beschränkungen: Ist die Fahrt nach dem neuen Gesetz ausgenommen (§ 27 Abs 2 und 4, § 48)?

@key p27/abs2/satz1
@key p27/abs2/z1
@key p27/abs2/z3
@key p27/abs2/z4
@key p27/abs2/z5
@key p27/abs2/z6
@key p27/abs2/z7
@key p27/abs2/z8
@key p27/abs4
@key p48/t1 -/
def ausgenommenFahrverbotNeu (f : Fahrt) : Wertung :=
  if f.dienstfahrt || f.hilfsdienst || (f.einzelfallGekennzeichnet && !f.gruppeAusgeschlossen) || f.landForstHaupttaetigkeit ||
      f.elektroOderWasserstoff || f.flugplatz || f.ausweis29b then .ja
  else (versorgungsfahrt f).oder (f.lhAusnahme.oder f.militaerisch)

/-- Die Ausnahmen des alten IG-L (§ 14 Abs 2 und § 16 Abs 2) zur selben Fahrt, soweit die Merkmale reichen. `ja`: ein Merkmal, das beide Bestimmungen oder § 14 Abs 2 nennt; `offen`: Versorgung mit verderblichen Waren und Hilfsdienste nennt nur § 16 Abs 2, welche Bestimmung die Verordnung trägt, ist nicht Eingabe. -/
def altAusnahme (f : Fahrt) : Wertung :=
  if f.dienstfahrt || f.landForstHaupttaetigkeit || (f.einzelfallGekennzeichnet && !f.gruppeAusgeschlossen) || f.flugplatz || f.ausweis29b ||
      f.elektroOderWasserstoff || f.methanOderPluginHybrid || f.werkverkehrOderBerufsfahrzeug then .ja
  else if f.hilfsdienst || f.zweck == .verderblicheWaren then .offen
  else f.lhAusnahme.oder (f.militaerisch.und .offen)

/-- Fahrverbot: Bei einer Verordnung nach dem neuen Gesetz gilt § 27 Abs 2. Bei einer alten Verordnung sagt das Gesetz nicht, ob die neuen oder die alten Ausnahmen gelten: Antworten beide gleich, gilt diese Antwort, sonst `offen`.

@key p55/abs2 -/
def ausgenommenFahrverbot (g : Grundlage) (f : Fahrt) : Wertung :=
  match g with
  | .verordnung25 => ausgenommenFahrverbotNeu f
  | .altverordnung => if altAusnahme f = ausgenommenFahrverbotNeu f then ausgenommenFahrverbotNeu f else .offen

/-- Geschwindigkeitsbeschränkungen: Ist die Fahrt ausgenommen (§ 27 Abs 3 und 4, § 48)?

@key p27/abs3/satz1
@key p27/abs3/z1
@key p27/abs3/z2
@key p27/abs4 -/
def ausgenommenTempo (f : Fahrt) : Wertung :=
  if f.einsatzfahrtTempo || (f.elektroOderWasserstoff && f.elektroKennzeichen && f.autobahn && f.hinweisschilder) then .ja
  else f.lhAusnahme.oder f.militaerisch

/-- § 27 Abs 5 Satz 6: Ende der Ausnahme nach Abs 2 Z 4 (höchstens).

@key p27/abs5/satz6 -/
def ausnahmeHoechstensBis (erteilt : Datum) : Datum := Datum.plusMonate erteilt 36

/-- § 27 Abs 1 Satz 3 und 4: Ist für eine Beschränkung das Einvernehmen mit dem Bundesminister für Innovation, Mobilität und Infrastruktur nötig? Nur auf Autobahnen und Schnellstraßen, nur über drei Monate hinaus und nicht bei Verordnungen nach Abs 9.

@key p27/abs1/satz1
@key p27/abs1/satz3
@key p27/abs1/satz4 -/
def einvernehmenNoetig (autobahn verordnungAbs9 : Bool) (ueberDreiMonate : Bool) : Bool := autobahn && ueberDreiMonate && !verordnungAbs9

/-! ## Sätze -/

/-- Ein Privat-Pkw ohne jede Ausnahme; Ausgangspunkt der Beispiele. -/
def privatPkw : Fahrt where
  dienstfahrt := false
  euro6 := true
  zweck := .sonstiger
  nachweis := true
  hilfsdienst := false
  einzelfallGekennzeichnet := false
  gruppeAusgeschlossen := false
  landForstHaupttaetigkeit := false
  elektroOderWasserstoff := false
  flugplatz := false
  ausweis29b := false
  einsatzfahrtTempo := false
  elektroKennzeichen := false
  autobahn := false
  hinweisschilder := false
  lhAusnahme := .nein
  methanOderPluginHybrid := false
  werkverkehrOderBerufsfahrzeug := false
  militaerisch := .nein

/-- Der Privat-Pkw, auch mit Euro 6, ist weder vom Fahrverbot noch vom Tempolimit ausgenommen. -/
theorem igl27_privatpkw :
    ausgenommenFahrverbot .verordnung25 privatPkw = .nein ∧ ausgenommenTempo privatPkw = .nein := by decide

/-- Elektroauto: vom Fahrverbot ausgenommen; vom Tempolimit nur mit Kennzeichen, auf Autobahn oder Schnellstraße und mit Schildern. -/
theorem igl27_elektroauto :
    ausgenommenFahrverbot .verordnung25 { privatPkw with elektroOderWasserstoff := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true, autobahn := true, hinweisschilder := true } = .ja ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, autobahn := true, hinweisschilder := true } = .nein ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true, hinweisschilder := true } = .nein ∧
    ausgenommenTempo { privatPkw with elektroOderWasserstoff := true, elektroKennzeichen := true, autobahn := true } = .nein := by decide

/-- Versorgungsfahrt: nur Euro 6 und einer der drei Zwecke; ohne Nachweis offen. -/
theorem igl27_versorgungsfahrten :
    ausgenommenFahrverbot .verordnung25 { privatPkw with zweck := .verderblicheWaren } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with zweck := .medizinischeVersorgung } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with zweck := .druckwerke } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with zweck := .druckwerke, euro6 := false } = .nein ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with zweck := .verderblicheWaren, nachweis := false } = .offen ∧
    ausgenommenTempo { privatPkw with zweck := .medizinischeVersorgung } = .nein := by decide

/-- Die übrigen Ausnahmen vom Fahrverbot, eine nach der anderen; der Einzelfall fällt weg, wenn die Verordnung die Gruppe ausschließt. -/
theorem igl27_fahrverbot_ausnahmen :
    ausgenommenFahrverbot .verordnung25 { privatPkw with dienstfahrt := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with hilfsdienst := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with einzelfallGekennzeichnet := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with einzelfallGekennzeichnet := true, gruppeAusgeschlossen := true } = .nein ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with landForstHaupttaetigkeit := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with flugplatz := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with ausweis29b := true } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with lhAusnahme := .ja } = .ja ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with militaerisch := .offen } = .offen := by decide

/-- Tempolimit: Einsatzfahrten sind ausgenommen, eine bloße Dienstfahrt nach Z 1 nicht. -/
theorem igl27_speed_ausnahmen :
    ausgenommenTempo { privatPkw with einsatzfahrtTempo := true } = .ja ∧
    ausgenommenTempo { privatPkw with dienstfahrt := true } = .nein ∧
    ausgenommenTempo { privatPkw with lhAusnahme := .ja } = .ja ∧
    ausgenommenTempo { privatPkw with lhAusnahme := .offen } = .offen := by decide

/-- Alte Verordnung: Wo altes und neues Recht gleich antworten, gilt die Antwort; beim Plug-in-Hybrid, bei den Versorgungs- und Hilfsdienstfahrten und beim Werkverkehr ist sie offen. -/
theorem igl27_altverordnung_ausnahmen :
    ausgenommenFahrverbot .altverordnung privatPkw = .nein ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with elektroOderWasserstoff := true } = .ja ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with dienstfahrt := true } = .ja ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with methanOderPluginHybrid := true } = .offen ∧
    ausgenommenFahrverbot .verordnung25 { privatPkw with methanOderPluginHybrid := true } = .nein ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with werkverkehrOderBerufsfahrzeug := true } = .offen ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with zweck := .medizinischeVersorgung } = .offen ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with zweck := .verderblicheWaren } = .offen ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with hilfsdienst := true } = .offen ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with militaerisch := .ja } = .offen ∧
    ausgenommenFahrverbot .altverordnung { privatPkw with lhAusnahme := .ja } = .ja := by decide

/-- Die Ausnahmen des alten Rechts, ein Merkmal nach dem anderen. -/
theorem igl27_altausnahme :
    altAusnahme privatPkw = .nein ∧
    altAusnahme { privatPkw with dienstfahrt := true } = .ja ∧
    altAusnahme { privatPkw with landForstHaupttaetigkeit := true } = .ja ∧
    altAusnahme { privatPkw with einzelfallGekennzeichnet := true } = .ja ∧
    altAusnahme { privatPkw with einzelfallGekennzeichnet := true, gruppeAusgeschlossen := true } = .nein ∧
    altAusnahme { privatPkw with flugplatz := true } = .ja ∧
    altAusnahme { privatPkw with ausweis29b := true } = .ja ∧
    altAusnahme { privatPkw with elektroOderWasserstoff := true } = .ja ∧
    altAusnahme { privatPkw with werkverkehrOderBerufsfahrzeug := true } = .ja ∧
    altAusnahme { privatPkw with hilfsdienst := true } = .offen ∧
    altAusnahme { privatPkw with zweck := .verderblicheWaren } = .offen ∧
    altAusnahme { privatPkw with zweck := .medizinischeVersorgung } = .nein ∧
    altAusnahme { privatPkw with militaerisch := .ja } = .offen := by decide

/-- Die Verordnungsgrundlage. -/
theorem igl27_grundlage :
    verordnungsGrundlage true false false = .ja ∧ verordnungsGrundlage false true false = .ja ∧
    verordnungsGrundlage false false false = .nein ∧ verordnungsGrundlage false false true = .offen := by decide

private def altAnlage : Anlage := ⟨some ⟨2024, 3, 1⟩, .nein, .nein⟩

/-- Eine vor weniger als fünf Jahren genehmigte Anlage ist ausgenommen, auch genau fünf Jahre nach der Genehmigung; einen Tag später nicht. Eine dem festgelegten Stand entsprechende Anlage ist ausgenommen, außer der Stand ist veraltet (Abs 3). -/
theorem igl27_anlagen_ausnahme :
    anlagenmassnahme altAnlage ⟨2029, 3, 1⟩ .standDerTechnik .nein .nein = .nein ∧
    anlagenmassnahme altAnlage ⟨2029, 3, 2⟩ .standDerTechnik .nein .nein = .ja ∧
    anlagenmassnahme ⟨none, .ja, .nein⟩ ⟨2030, 1, 1⟩ .standDerTechnik .nein .nein = .nein ∧
    anlagenmassnahme ⟨none, .ja, .ja⟩ ⟨2030, 1, 1⟩ .standDerTechnik .nein .nein = .ja ∧
    anlagenmassnahme ⟨none, .ja, .offen⟩ ⟨2030, 1, 1⟩ .standDerTechnik .nein .nein = .offen ∧
    anlagenmassnahme ⟨none, .nein, .nein⟩ ⟨2030, 1, 1⟩ .darueberHinaus .nein .nein = .nein ∧
    anlagenmassnahme ⟨none, .nein, .nein⟩ ⟨2030, 1, 1⟩ .darueberHinaus .ja .nein = .ja ∧
    anlagenmassnahme ⟨none, .nein, .nein⟩ ⟨2030, 1, 1⟩ .standDerTechnik .nein .ja = .nein := by decide

/-- Auch eine am Tag des Inkrafttretens genehmigte Anlage ist ausgenommen. -/
theorem igl27_anlage_am_stichtag :
    anlagenmassnahme ⟨some ⟨2029, 3, 1⟩, .nein, .nein⟩ ⟨2029, 3, 1⟩ .standDerTechnik .nein .nein = .nein := by decide

/-- Abweichende Maßnahme nur auf Antrag und bei gleichwertiger Minderung. -/
theorem igl27_abweichung :
    abweichungZulassbar true .ja = .ja ∧ abweichungZulassbar true .offen = .offen ∧ abweichungZulassbar false .ja = .nein := by decide

/-- Ausnahmebescheid höchstens 36 Monate; das Einvernehmen ist nur auf Autobahnen über drei Monate nötig, nicht bei Abs 9. -/
theorem igl27_dauer :
    ausnahmeHoechstensBis ⟨2027, 2, 15⟩ = ⟨2030, 2, 15⟩ ∧ ausnahmeHoechstensBis ⟨2028, 2, 29⟩ = ⟨2031, 2, 28⟩ ∧
    einvernehmenNoetig true false true = true ∧ einvernehmenNoetig true false false = false ∧
    einvernehmenNoetig true true true = false ∧ einvernehmenNoetig false false true = false := by decide +kernel

/-- Über den Plan hinaus, Einzelfallkennzeichnung und Vollzugsbehörde. -/
theorem igl27_vollzug :
    ueberPlanHinaus .nein .nein = .ja ∧ ueberPlanHinaus .ja .nein = .nein ∧ ueberPlanHinaus .nein .ja = .nein ∧
    ueberPlanHinaus .nein .offen = .offen ∧ einzelfallKennzeichnung .ja .ja false = .ja ∧ einzelfallKennzeichnung .ja .nein false = .nein ∧
    einzelfallKennzeichnung .nein .ja false = .nein ∧ einzelfallKennzeichnung .offen .ja false = .offen ∧
    einzelfallKennzeichnung .ja .ja true = .nein ∧
    vollzugsbehoerde true true true = .bezirksverwaltungsbehoerde ∧ vollzugsbehoerde false true true = .landeshauptmann ∧
    vollzugsbehoerde false true false = .bezirksverwaltungsbehoerde ∧ vollzugsbehoerde false false true = .fachbehoerde := by decide

/-! ## Stellen ohne Rechenregel

@nicht-modelliert p25/abs2-4: Inhalt und Erlassung der Verordnung; Evaluierung ohne bestimmte Abstände
@nicht-modelliert p26/abs5: ‚kann‘: Verordnungsermächtigung für mobile Geräte
@nicht-modelliert p27/abs1/satz2: Gelegenheit zur Stellungnahme ohne Folge für das Ergebnis
@nicht-modelliert p27/abs1/satz5: ‚insbesondere‘: Beispiele für zeitliche und räumliche Beschränkungen
@nicht-modelliert p27/abs1/z1-4: ‚insbesondere‘: Beispiele für zeitliche und räumliche Beschränkungen
@nicht-modelliert p27/abs1/s1: ‚können‘: flexible Verkehrsbeeinflussungssysteme
@nicht-modelliert p27/abs5/satz2-3: örtliche Zuständigkeit; ändert nicht, ob die Ausnahme besteht
@nicht-modelliert p27/abs6: Verordnungsermächtigung zur Gestaltung der Kennzeichnung
@nicht-modelliert p27/abs7: Amtshilfe der Straßenaufsicht und Bundespolizei
@nicht-modelliert p27/abs8: Kundmachung; ob entsprechend kundgemacht wurde, ist in `IGL2027.Strafen.beurteile` Eingabe
@nicht-modelliert p27/abs9-12: Ermächtigung (‚kann‘) und Inhalt der Verordnung für Verkehrsbeeinflussungsanlagen; die Voraussetzungen sind Wertungen
@nicht-modelliert p27/abs13: Befugnis der Straßenaufsicht zu Zwangsmaßnahmen (‚berechtigt‘)
@nicht-modelliert p27/abs14: Überwachungstechnik
@nicht-modelliert p31/abs4: Rechtsmittelinstanz (Verwaltungsgericht); kein Ergebnis dieses Moduls hängt davon ab
-/

end AustrianLawLean.IGL2027.Massnahmen
