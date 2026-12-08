import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Vergnügungssteuer (Lustbarkeitsabgabe) der Gemeinden für Veranstaltungen: Burgenland, Kärnten, Salzburg, Steiermark, Vorarlberg

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Für 2027 ist keine Änderung dieser Gesetze kundgemacht gefunden.
Rechtsgrundlage der Gemeinden: § 16 Abs 1 Z 9 und § 17 Abs 3 Z 1 FAG 2024 (`NOR40258545`, siehe `Grundlagen/Abgabenarten.lean`); die Gemeinde setzt den Satz fest (**Eingabe**), das Landesgesetz gibt den Rahmen.
**Automaten, Spielapparate und Wettterminals gehören nicht hierher** (AP 119, `GSpG/Landesabgaben.lean`).

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Lustbarkeitsabgabegesetz 1969, §§ 1 bis 10 | `LBG12001378`, `LBG12001379`, `LBG40021002`, `LBG12001381`, `LBG12001383`, `LBG12001384`, `LBG12001385`, `LBG40002102` |
| Kärnten | Kärntner Vergnügungssteuergesetz (K-VSG), §§ 1, 2, 5, 6 | `LKT12000726`, `LKT40008529`, `LKT40008532`, `LKT40008533` |
| Salzburg | Vergnügungssteuergesetz 1998, §§ 1 bis 4, 7, 9, 10, 15, 16, 18 | `LSB12013863`, `LSB12013864`, `LSB40030597`, `LSB12013866`, `LSB40002318`, `LSB12013871`, `LSB12013872`, `LSB12013877`, `LSB12013878`, `LSB40030599` |
| Steiermark | Lustbarkeitsabgabegesetz 2003, §§ 1, 4, 5 | `LST40019478`, `LST40019480`, `LST40000626` |
| Vorarlberg | Gemeindevergnügungssteuergesetz, §§ 1, 2, 3, 6 | `LVB40041069`, `LVB40041070`, `LVB40041071`, `LVB40041074` |
| Niederösterreich, Oberösterreich, Tirol | **für Veranstaltungen kein Landesgesetz gefunden** (siehe Befunde) | – |
| Wien | Wiener Vergnügungssteuergesetz 2005: **nicht gelesen** | – |

Zitate (Wortlaut RIS):
* **FAG 2024, § 17 Abs 3 Z 1 (`NOR40258545`):** Lustbarkeitsabgaben, „die in Hundertteilen des Eintrittsgeldes erhoben werden, allgemein bis zum Ausmaß von 25 %, bei Filmvorführungen bis zum Ausmaß von 10 % des Eintrittsgeldes mit Ausschluss der Abgabe“.
* **Burgenland, § 7 und § 8 Abs 4 (`LBG12001384`, `LBG12001385`):** „Der Gemeinderat setzt die Höhe der Abgabe in vollen Hundertteilen des Eintrittspreises (ausschließlich Lustbarkeitsabgabe, Opferfürsorgezuschlag, Aufführungsentgelte für Musik) bis zum Höchstausmaß von 25 v.H., bei Filmvorführungen bis zum Höchstausmaß von 10 v.H. fest.“ „Für Freikarten und verbilligt abgegebene Karten ist die Abgabe nach dem normalen Eintrittspreis zu entrichten.“
  § 10 Abs 1 und 3 (`LBG40002102`): „Für Volksbelustigungen (§ 2 Abs. 1 Z 3) beträgt die Pauschalabgabe pro Tag das Zwanzigfache des Einzelpreises oder Einsatzes.“ Veranstaltungen ohne Eintrittskarten: „nach der Größe der benützten Zuschauerfläche bemessen und beträgt für je angefangene 10 m 2 1,05 Euro, für Veranstaltungen im Freien die Hälfte“.
* **Kärnten, § 5 Abs 1 und 7 (`LKT40008532`):** „ist ihr Ausmaß in Hundertsätzen des Eintrittsgeldes bis zum Höchstausmaß von 25 v. H. - bei Filmvorführungen bis zum Höchstausmaß von 10 v. H. - festzusetzen. Bei der Ermittlung der Bemessungsgrundlage haben die Umsatzsteuer und die Vergnügungssteuer außer Betracht zu bleiben.“
  „Der Pauschbetrag darf bei regelmäßigen Veranstaltungen 510 Euro monatlich, bei fallweisen Veranstaltungen 339 Euro je Veranstaltung nicht übersteigen.“ § 5 Abs 9: „Die Landesregierung hat mit Verordnung die Pauschbeträge (Abs. 4 bis 7) entsprechend den Änderungen des vom Österreichischen Statistischen Zentralamt verlautbarten Verbraucherpreisindexes oder eines jeweils an seine Stelle tretenden Indexes neu festzusetzen“.
  § 6 Abs 1 (`LKT40008533`): „Der Gemeinderat kann in der Verordnung über die Ausschreibung der Vergnügungssteuer Befreiungstatbestände schaffen.“
* **Salzburg, § 9 Abs 1 und 2, § 10 Abs 1 und 4, § 7 Abs 4 (`LSB12013871`, `LSB12013872`, `LSB40002318`):** „Die Kartensteuer kann von der Gemeinde für die im § 2 Abs. 2 Z 8 genannten Veranstaltungen höchstens mit 10 %, für alle anderen Veranstaltungen höchstens mit 25 % des Preises oder Entgeltes unter Einschluss der Abgabe festgelegt werden.“
  „sonstige Freikarten bis zum Ausmaß von 5% aller für die Veranstaltungen ausgegebenen Eintrittskarten, höchstens aber 50 Stück.“ „Die Abgabe ist nach dem auf der Karte angegebenen Preis unter Einschluss der Abgabe zu berechnen, auch wenn die Karte tatsächlich billiger abgegeben worden ist.“ „Die Umsatzsteuer zählt nicht zur Bemessungsgrundlage.“
  „Die Abgabensumme ist auf den nächsten durch 10 teilbaren Centbetrag zu runden; dabei sind Beträge ab einschließlich 5 Cent aufzurunden und Beträge unter 5 Cent abzurunden.“ § 16 Abs 1, § 18 Abs 1 (`LSB12013878`, `LSB40030599`): „Die Bauschabgabe kann von der Gemeinde mit täglich höchstens bis zum Zwanzigfachen des Einzelpreises festgelegt werden.“ „Die Bauschabgabe kann von der Gemeinde bis zu einem Satz von 1,34 € für je angefangene 10 m2 des benützten Raumes, für die im Freien gelegenen Teile mit der Hälfte dieses Satzes, festgelegt werden.“
* **Steiermark, § 4 Abs 1 und 4 (`LST40019480`):** „Die Gemeinde ist ermächtigt, die Höhe der Abgabe in Prozentsätzen des Eintrittsgeldes bis zum Höchstausmaß von 25 Prozent, bei Filmvorführungen bis zum Höchstausmaß von 10 Prozent festzusetzen. Bei der Ermittlung der Bemessungsgrundlage haben die Umsatzsteuer und die Lustbarkeitsabgabe außer Betracht zu bleiben.“
  „Der Pauschalbetrag darf bei regelmäßigen Veranstaltungen 440 Euro monatlich, bei fallweisen Veranstaltungen 300 Euro je Veranstaltung nicht übersteigen.“ § 5 Abs 1 (`LST40000626`): „Sie kann auch bestimmen, ob und inwieweit von der Abgabe zu befreien sind“.
* **Vorarlberg, § 1 Abs 3 und § 6 Abs 2 (`LVB40041069`, `LVB40041074`):** „In dem Beschluss über die Erhebung der Vergnügungssteuer ist die Höhe der Steuer festzusetzen“; „Als Eintrittsgeld ist das gesamte Entgelt anzusehen, das für die Teilnahme an der Veranstaltung ausschließlich der Vergnügungssteuer selbst gefordert wird“.

## Rechtsprechung

Zur Vergnügungssteuer für **Veranstaltungen** (Eintrittsgeld) wurde im RIS keine gefestigte Rechtsprechung mit Zahlen gefunden. Die im RIS gefundenen Entscheidungen betreffen Automaten und Wetten und sind hier nicht modelliert (Orientierung): VwGH Ra 2025/13/0007 (Wr. Vergnügungssteuergesetz 2005), Ra 2022/15/0090 und Ra 2021/15/0045 (Vorarlberg, § 2 Abs 3 lit l, Wettterminals), Ra 2020/15/0104 (Tiroler Vergnügungssteuergesetz 2017), VfGH zum Oö. Lustbarkeitsabgabengesetz 2015 (Spielapparate).
**Kein Praxisfall** (genannt in der Paketdatei unter `offen`).

## Befunde

* **Salzburg bemisst vom Preis einschließlich der Abgabe, die anderen Länder ohne Abgabe.** Bei gleichem Kartenpreis und gleichem Satz ist die Abgabe in Salzburg höher: bei 25 % und einem Kartenpreis von 10 Euro (einschließlich der Abgabe; die Umsatzsteuer ist, wo das Gesetz sie ausnimmt, nicht darin gerechnet) in Salzburg 2,50 Euro, in Burgenland, Kärnten, der Steiermark und Vorarlberg 2 Euro (`karte_gleicher_preis`).
  Das Höchstausmaß von 25 % vom Preis mit Abgabe entspricht einem Satz von 33,3 % der Bemessungsgrundlage ohne Abgabe und liegt damit über dem Höchstausmaß von 25 % des Eintrittsgeldes „mit Ausschluss der Abgabe“ nach § 17 Abs 3 Z 1 FAG 2024 (`sbg_ueber_fag`). **Spannung zwischen Landesgesetz und FAG, nicht geklärt;** das Modell folgt dem Landesgesetz und weist die Spannung aus.
* **Umsatzsteuer: Ausdrücklich außer Betracht bleibt sie nur in Kärnten (§ 5 Abs 1), der Steiermark (§ 4 Abs 1) und Salzburg (§ 10 Abs 4).** Burgenland (§ 7: Eintrittspreis „ausschließlich Lustbarkeitsabgabe, Opferfürsorgezuschlag, Aufführungsentgelte für Musik“) und Vorarlberg (§ 6 Abs 2: „ausschließlich der Vergnügungssteuer selbst“) nennen die Umsatzsteuer nicht; der gelesene Wortlaut sagt dort nicht, ob sie zum Eintrittsgeld zählt (**nicht geklärt**). Das FAG 2024 nennt nur den Ausschluss der Abgabe. Die Grundlage ist im Modell Eingabe; wer sie berechnet, muss das für Burgenland und Vorarlberg selbst klären.
* **Vorarlberg: Das Landesgesetz nennt keinen Höchstsatz in Hundertteilen;** die Gemeinde „setzt die Höhe fest“ (§ 1 Abs 3). Das Modell verwendet nur den Rahmen des FAG 2024 (25 %, Film 10 % des Eintrittsgeldes ohne Abgabe; `rahmen_quelle`); der Pauschalrahmen des Landesgesetzes (700 und 1.000 Euro) betrifft nur Wettterminals und Glücksspielgeräte, nicht modelliert.
* **Befreiungen: Burgenland zählt Befreiungen im Gesetz auf, Kärnten, Salzburg (Abs 2), die Steiermark und (nach § 1 Abs 3, Lesart) Vorarlberg überlassen sie der Gemeinde.** Gesetzlich befreit sind Theater mit regelmäßigen Zuschüssen (alle fünf Länder) und GSpG-Ausspielungen der Konzessionäre (Burgenland, Kärnten, Salzburg, Vorarlberg; in der Steiermark nur die Theater, § 1 Abs 4) (`theater_befreit`, `gspg_befreit`, `unterricht_befreiung`).
* **Kärnten und Steiermark: Die Pauschalbeträge sind Gesetzeswerte, die eine Verordnung der Landesregierung nach dem Verbraucherpreisindex neu festsetzen kann.** Eine solche Verordnung (Kärnten § 5 Abs 9, Steiermark § 4 Abs 7) wurde **nicht gefunden**; die Beträge 510/339 Euro und 440/300 Euro sind Grundbeträge nach dem Gesetzestext, nicht geprüft als geltende Werte (`pauschal_rahmen`).
* **Burgenland: Freikarten und verbilligte Karten werden zum normalen Preis besteuert (§ 8 Abs 4); Salzburg nimmt Freikarten bis 25 % (Beruf, öffentliche Aufgabe) und sonstige bis 5 %, höchstens 50 Stück, aus der Bemessung** (`freikarten_beispiele`). Vorarlberg (§ 6 Abs 5) lässt unentgeltlich ausgegebene Eintrittskarten „auf Antrag“ unberücksichtigt, wenn sie als solche kenntlich gemacht sind und die Unentgeltlichkeit nachgewiesen ist, und besteuert verbilligte Karten nach dem aufgedruckten Preis, ohne Zahlenmaß wie Salzburg; Antrag und Nachweis sind nicht modelliert (`kartenInBemessung` gibt dort kein Ergebnis). Für Kärnten und Steiermark steht in den gelesenen Bestimmungen (Kärnten §§ 2, 5, Steiermark §§ 3, 4) keine Regel.
* **Niederösterreich, Oberösterreich und Tirol: für Veranstaltungen kein Landesgesetz gefunden.** In Oberösterreich regelt das Lustbarkeitsabgabengesetz 2015 nur Spielapparate und Wettterminals und beendet die Verpflichtung für Veranstaltungs-Lustbarkeiten nach dem Gesetz von 1979 (§ 3 Abs 3); das Tiroler Vergnügungssteuergesetz 2017 erfasst nur Spielautomaten und Wettterminals; für Niederösterreich wurde nichts gefunden. **Nicht gefunden, nicht „gibt es nicht“;** der Rahmen des FAG 2024 besteht dennoch (`nicht_gefunden`).

**Annahmen:** (1) Beträge in Cent; die Gemeinde gibt den Hundertsatz in ganzen Hundertteilen ein (die gebrochenen Hundertteile sind nicht modelliert, nur Burgenland verlangt ausdrücklich „volle Hundertteile“). (2) Die Bemessungsgrundlage ist **Eingabe**: der Eintrittspreis, in Salzburg einschließlich, sonst ohne die Abgabe (`Bemessung`); die Umsatzsteuer bleibt nur in Kärnten, der Steiermark und Salzburg ausdrücklich außer Betracht (siehe Befund). `abgabeAusKartenpreis` rechnet einen Kartenpreis einschließlich der Abgabe auf die Grundlage um (Lesart: Die Abgabe ist im Kartenpreis enthalten); sie rundet zweimal ab (Grundlage, dann Abgabe), sodass Grundlage und Abgabe zusammen um bis zu 2 Cent unter dem Kartenpreis liegen können (`kartenpreis_rundung`, Befund, kein Wortlaut).
(2a) Die Flächenabgabe im Freien ist die Hälfte des Betrags, abgerundet; der Wortlaut regelt weder die Rundung noch, ob der Satz oder der Betrag halbiert wird (Burgenland § 10 Abs 3: „für Veranstaltungen im Freien die Hälfte“; Salzburg § 18 Abs 1: „für die im Freien gelegenen Teile mit der Hälfte dieses Satzes“, das Modell kennt nur ganz im Freien oder ganz im Raum).
(3) Abrundung auf ganze Cent, in Salzburg auf 10 Cent nach § 7 Abs 4 (je Veranstaltung gerechnet, das Gesetz rundet die Abgabensumme). (4) Ein Hundertsatz der Gemeinde über dem Rahmen ist unzulässig. (5) „Film“ meint die Filmvorführung nach dem jeweiligen Gesetz (Salzburg § 2 Abs 2 Z 8, Videofilme gehören nicht dazu).
(6) Die Zuordnung einer Veranstaltung zu einem Befreiungsgrund ist Eingabe.

## Nicht modelliert

* Automaten, Spielapparate, Musikautomaten, Wettterminals und Geldspielapparate (AP 119; Kärnten § 5 Abs 4 bis 6a, Salzburg § 17, Steiermark § 4 Abs 5, Vorarlberg § 6 Abs 1).
* Burgenland § 10 Abs 1 (Pauschalabgabe für Volksbelustigungen: „das Zwanzigfache des Einzelpreises oder Einsatzes“ je Tag) und Salzburg § 16 (Bauschabgabe täglich bis zum Zwanzigfachen des Einzelpreises), Burgenland § 10 Abs 5 und Salzburg § 15 (Hundertteile der Bruttoeinnahmen, Roheinnahmen ohne Umsatzsteuer), Salzburg § 18 Abs 3 (vier Stunden als eine Veranstaltung), Kärnten § 5 Abs 3 (Pauschbetrag bei fehlendem Eintrittsgeld, nur Obergrenze modelliert).
* Fälligkeit, Anmeldung, Sicherheitsleistung, Abgabenerklärung, Verwaltungsstrafen, Vereinbarungen nach Burgenland § 6 Abs 3, die Zuordnung nach Salzburg § 4 Abs 2 (Kartensteuer oder Bauschabgabe).
* Das Eintrittsgeld bei Speisen und Getränken im Entgelt (Salzburg § 10 Abs 2, Vorarlberg § 6 Abs 2), Sonderzahlungen, Programme und Kataloge, Wiener Vergnügungssteuergesetz 2005.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Vergnuegungssteuer

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Woher der Rahmen kommt. -/
inductive Rahmenquelle where
  /-- Das Landesgesetz nennt den Höchstsatz in Hundertteilen. -/
  | landesgesetz
  /-- Nur das FAG 2024 nennt den Höchstsatz (Vorarlberg). -/
  | finanzausgleich
  deriving DecidableEq, Repr

/-- Die Bemessungsgrundlage der Kartensteuer. -/
inductive Bemessung where
  /-- Eintrittspreis ohne die Abgabe: Burgenland, Kärnten, Steiermark, Vorarlberg (Umsatzsteuer: Kärnten und Steiermark nehmen sie aus, Burgenland und Vorarlberg nennen sie nicht). -/
  | ohneAbgabe
  /-- Preis einschließlich der Abgabe (die Umsatzsteuer zählt nicht zur Bemessungsgrundlage, § 10 Abs 4): Salzburg. -/
  | mitAbgabe
  deriving DecidableEq, Repr

/-- Ein Befreiungsgrund (Auswahl). -/
inductive Grund where
  /-- Theater mit regelmäßigen Zuschüssen von Bund, Land oder Gemeinde. -/
  | theaterMitZuschuss
  /-- Ausspielungen nach § 2 GSpG durch Konzessionäre und Bewilligungsinhaber. -/
  | gspgAusspielung
  /-- Veranstaltungen, die lediglich dem Unterricht oder wissenschaftlichen oder Bildungszwecken dienen. -/
  | unterricht
  /-- Veranstaltungen zu gemeinnützigen oder mildtätigen Zwecken. -/
  | gemeinnuetzig
  deriving DecidableEq, Repr

/-- Eine Veranstaltung (ohne Automaten). -/
structure Veranstaltung where
  /-- Filmvorführung (Höchstausmaß 10 statt 25 Hundertteile). -/
  film : Bool
  /-- Ein Befreiungsgrund nach dem Landesgesetz, falls vorhanden. -/
  grund : Option Grund
  /-- Die Gemeinde hat den Grund in ihrer Verordnung zur Befreiung bestimmt (wo das Landesgesetz es der Gemeinde überlässt). -/
  gemeindeBefreit : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis. -/
inductive Ergebnis where
  /-- Die Veranstaltung ist befreit. -/
  | befreit
  /-- Die Abgabe in Cent. -/
  | betrag (cent : Nat)
  /-- Der Hundertsatz der Gemeinde liegt über dem Rahmen. -/
  | satzUnzulaessig
  /-- Für Veranstaltungen wurde kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“** (Niederösterreich, Oberösterreich, Tirol). -/
  | keinLandesgesetzGefunden
  /-- Das Wiener Gesetz ist in diesem Modell nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Hat das Land ein gelesenes Gesetz für Veranstaltungen? -/
def gelesen : Land → Bool
  | .burgenland | .kaernten | .salzburg | .steiermark | .vorarlberg => true
  | _ => false

/-- Der Höchstsatz in Hundertteilen (25, bei Film 10); Burgenland, Kärnten, Salzburg und Steiermark nach dem Landesgesetz, Vorarlberg nach dem FAG 2024. -/
def hoechstProzent (l : Land) (film : Bool) : Option Nat :=
  if gelesen l then some (if film then 10 else 25) else none

/-- Woher der Rahmen kommt. -/
def rahmenquelle (l : Land) : Option Rahmenquelle :=
  match l with
  | .vorarlberg => some .finanzausgleich
  | .burgenland | .kaernten | .salzburg | .steiermark => some .landesgesetz
  | _ => none

/-- Die Bemessungsgrundlage nach dem Landesgesetz. -/
def bemessung : Land → Bemessung
  | .salzburg => .mitAbgabe
  | _ => .ohneAbgabe

/-- Ist der Grund **im Gesetz** befreit (ohne Verordnung der Gemeinde)? Theater mit Zuschüssen: Burgenland, Kärnten (§ 2 Abs 5), Salzburg (§ 3 Abs 1 Z 1), Steiermark (§ 1 Abs 4), Vorarlberg (§ 3 lit a); GSpG-Ausspielungen: Burgenland, Kärnten, Salzburg, Vorarlberg; Unterricht und Bildung nur im Burgenland (§ 3 Z 2); sonst Sache der Gemeinde. -/
def gesetzlichBefreit (l : Land) : Grund → Bool
  | .theaterMitZuschuss => gelesen l
  | .gspgAusspielung => gelesen l && l != .steiermark
  | .unterricht => l == .burgenland
  | .gemeinnuetzig => false

/-- Kann die Gemeinde den Grund befreien? Kärnten (§ 6), Salzburg (§ 3 Abs 2), Steiermark (§ 5) und Vorarlberg (§ 1 Abs 3) für Unterricht und Gemeinnütziges; im Burgenland steht Gemeinnütziges nur bei zwei Veranstaltungen der Feuerwehr zur Wahl (§ 4, nicht modelliert), in Vorarlberg kann der Beschluss „einzelne Arten von Vergnügungen“ ausnehmen (§ 1 Abs 3; Lesart: auch diese Gründe). -/
def gemeindeKannBefreien (l : Land) : Grund → Bool
  | .unterricht => l == .kaernten || l == .salzburg || l == .steiermark || l == .vorarlberg
  | .gemeinnuetzig => l == .kaernten || l == .salzburg || l == .steiermark || l == .vorarlberg
  | _ => false

/-- Ist die Veranstaltung befreit? -/
def befreit (l : Land) (v : Veranstaltung) : Bool :=
  match v.grund with
  | none => false
  | some g => gesetzlichBefreit l g || (v.gemeindeBefreit && gemeindeKannBefreien l g)

/-- Auf 10 Cent runden (Salzburg § 7 Abs 4): ab 5 Cent auf, darunter ab. -/
def runde10 (n : Nat) : Nat := (n + 5) / 10 * 10

/-- Die Kartensteuer in Cent: Bemessungsgrundlage mal Hundertsatz, abgerundet; in Salzburg auf 10 Cent gerundet. -/
def kartenabgabe (l : Land) (grundlageCent satz : Nat) : Nat :=
  match l with
  | .salzburg => runde10 (grundlageCent * satz / 100)
  | _ => grundlageCent * satz / 100

/-- Die Grundlage aus einem Kartenpreis (einschließlich der Abgabe): in Salzburg der Preis selbst, sonst der Preis ohne die Abgabe `p = preis · 100 / (100 + satz)` (abgerundet). Lesart: Die Abgabe ist im Kartenpreis enthalten; die Umsatzsteuer ist, wo das Gesetz sie ausnimmt, nicht im Preis gerechnet. -/
def grundlageAusKartenpreis (l : Land) (preisCent satz : Nat) : Nat :=
  match bemessung l with
  | .mitAbgabe => preisCent
  | .ohneAbgabe => preisCent * 100 / (100 + satz)

/-- Die Kartensteuer aus einem Kartenpreis (einschließlich der Abgabe): doppelt abgerundet (Grundlage, dann Abgabe; Salzburg zuletzt auf 10 Cent gerundet), Grundlage und Abgabe zusammen können daher bis zu 2 Cent unter dem Preis liegen (`kartenpreis_rundung`). -/
def abgabeAusKartenpreis (l : Land) (preisCent satz : Nat) : Nat :=
  kartenabgabe l (grundlageAusKartenpreis l preisCent satz) satz

/-- Die Abgabe einer Veranstaltung nach Kartensteuer bei dem Hundertsatz der Gemeinde und der Grundlage. -/
def abgabe (l : Land) (v : Veranstaltung) (grundlageCent satz : Nat) : Ergebnis :=
  if gelesen l = false then (if l = .wien then .nichtGelesen else .keinLandesgesetzGefunden)
  else if befreit l v then .befreit
  else match hoechstProzent l v.film with
    | none => .keinLandesgesetzGefunden
    | some m => if satz ≤ m then .betrag (kartenabgabe l grundlageCent satz) else .satzUnzulaessig

/-- Pauschalrahmen in Cent nach den Gesetzeswerten (`regelmaessig`: je Monat, sonst je Veranstaltung): Kärnten 510 und 339 Euro, Steiermark 440 und 300 Euro; sonst keiner im gelesenen Wortlaut. **Grundbetrag, kein geprüfter geltender Wert** (Verordnung der Landesregierung nicht gefunden). -/
def pauschalHoechst (l : Land) (regelmaessig : Bool) : Option Nat :=
  match l, regelmaessig with
  | .kaernten, true => some 51000
  | .kaernten, false => some 33900
  | .steiermark, true => some 44000
  | .steiermark, false => some 30000
  | _, _ => none

/-- Hält ein Pauschbetrag den Rahmen ein? `none`: kein Rahmen im gelesenen Wortlaut. -/
def pauschalImRahmen (l : Land) (regelmaessig : Bool) (betragCent : Nat) : Option Bool :=
  (pauschalHoechst l regelmaessig).map fun m => decide (betragCent ≤ m)

/-- Satz je angefangene 10 m² für Veranstaltungen ohne Eintrittskarten in Cent: Burgenland 1,05 Euro (fest), Salzburg höchstens 1,34 Euro. -/
def flaechensatz : Land → Option Nat
  | .burgenland => some 105
  | .salzburg => some 134
  | _ => none

/-- Die Zahl der angefangenen 10 m². -/
def zehner (m2 : Nat) : Nat := (m2 + 9) / 10

/-- Die Flächenabgabe in Cent bei dem Satz der Gemeinde (Burgenland: fest, kein Spielraum), im Freien die Hälfte (abgerundet; die Rundung ist nicht geregelt), in Salzburg auf 10 Cent gerundet. -/
def flaechenabgabe (l : Land) (m2 : Nat) (imFreien : Bool) (satz : Nat) : Option Nat :=
  match flaechensatz l with
  | none => none
  | some m =>
    let s := if l = .burgenland then m else satz
    if s ≤ m then
      let roh := s * zehner m2
      let h := if imFreien then roh / 2 else roh
      some (if l = .salzburg then runde10 h else h)
    else none

/-- Die Zahl der Karten in der Bemessung nach dem Umgang mit Freikarten: Burgenland zählt alle (§ 8 Abs 4), Salzburg lässt Berufs- und öffentliche-Aufgaben-Freikarten bis 25 % und sonstige bis 5 %, höchstens 50 Stück, aus; Vorarlberg lässt unentgeltliche Karten auf Antrag und Nachweis aus (§ 6 Abs 5, kein Zahlenmaß, nicht modelliert: `none`); Kärnten und Steiermark: keine Regel in den gelesenen Bestimmungen (`none`). -/
def kartenInBemessung (l : Land) (ausgegeben berufsFrei sonstFrei : Nat) : Option Nat :=
  match l with
  | .burgenland => some ausgegeben
  | .salzburg => some (ausgegeben - (min berufsFrei (ausgegeben * 25 / 100) + min sonstFrei (min (ausgegeben * 5 / 100) 50)))
  | _ => none

/-! ## Sätze -/

/-- Burgenland, Kärnten, Salzburg, Steiermark und Vorarlberg: Höchstsatz 25 Hundertteile, bei Film 10; ein Hundertteil mehr ist unzulässig, die Grenze selbst zulässig (Grenzfall, für die Abgabe einer nicht befreiten Veranstaltung). Der erste Teil ist ein Definitionssatz (ausgewiesen). -/
theorem hoechstsaetze_grenzen (l : Land) (h : gelesen l = true) (g : Nat) :
    (hoechstProzent l false = some 25 ∧ hoechstProzent l true = some 10) ∧
    abgabe l ⟨false, none, false⟩ g 25 = .betrag (kartenabgabe l g 25) ∧ abgabe l ⟨false, none, false⟩ g 26 = .satzUnzulaessig ∧
    abgabe l ⟨true, none, false⟩ g 10 = .betrag (kartenabgabe l g 10) ∧ abgabe l ⟨true, none, false⟩ g 11 = .satzUnzulaessig := by
  simp [hoechstProzent, abgabe, befreit, h]

/-- Beispiel: Burgenland, Kartensteuer 25 Hundertteile von 10 Euro: 2,50 Euro; 26 Hundertteile sind unzulässig; Film 10 zulässig, 11 unzulässig. -/
theorem burgenland_beispiel :
    abgabe .burgenland ⟨false, none, false⟩ 1000 25 = .betrag 250 ∧ abgabe .burgenland ⟨false, none, false⟩ 1000 26 = .satzUnzulaessig ∧
    abgabe .burgenland ⟨true, none, false⟩ 1000 10 = .betrag 100 ∧ abgabe .burgenland ⟨true, none, false⟩ 1000 11 = .satzUnzulaessig := by decide

/-- Salzburg bemisst vom Preis mit Abgabe, die anderen Länder ohne: bei gleichem Kartenpreis (10 Euro, mit Abgabe) und 25 Hundertteilen beträgt die Abgabe in Salzburg 2,50 Euro, im Burgenland, in Kärnten, der Steiermark und Vorarlberg 2 Euro. Das ist ein Befund über die Bemessung, kein Definitionssatz. -/
theorem karte_gleicher_preis :
    abgabeAusKartenpreis .salzburg 1000 25 = 250 ∧ abgabeAusKartenpreis .burgenland 1000 25 = 200 ∧
    abgabeAusKartenpreis .kaernten 1000 25 = 200 ∧ abgabeAusKartenpreis .steiermark 1000 25 = 200 ∧
    abgabeAusKartenpreis .vorarlberg 1000 25 = 200 := by decide

/-- Befund (Rundung, kein Wortlaut): `abgabeAusKartenpreis` rundet zweimal ab. Beim Kartenpreis 9,01 Euro und 25 Hundertteilen sind die Grundlage 7,20 und die Abgabe 1,80 Euro, zusammen 9 Euro; bei einem Preis von 0,35 Euro und 3 Hundertteilen sind es 0,33 Euro und 0 Cent, zwei Cent weniger als der Preis (die Abgabe nach der Formel `preis · satz / (100 + satz)` wäre 1 Cent). -/
theorem kartenpreis_rundung :
    grundlageAusKartenpreis .burgenland 901 25 = 720 ∧ abgabeAusKartenpreis .burgenland 901 25 = 180 ∧
    grundlageAusKartenpreis .burgenland 35 3 = 33 ∧ abgabeAusKartenpreis .burgenland 35 3 = 0 := by decide

/-- Befund (Spannung, nicht geklärt): 25 Hundertteile des Preises mit Abgabe sind in Salzburg ein Drittel der Grundlage ohne Abgabe und damit mehr als die 25 Hundertteile des FAG 2024 („mit Ausschluss der Abgabe“). Beispiel ohne Rundung: Kartenpreis 75 Euro mit Abgabe, Abgabe 18,75 Euro, Grundlage ohne Abgabe 56,25 Euro, 25 Hundertteile davon sind 14,06 Euro, weniger als 18,75 Euro. -/
theorem sbg_ueber_fag : 7500 * 25 / 100 = 1875 ∧ 7500 - 1875 = 5625 ∧ 1875 * 3 = 5625 ∧ 5625 * 25 / 100 = 1406 ∧ 1406 < 1875 := by decide

/-- Der Rahmen kommt in Vorarlberg nur aus dem FAG, sonst aus dem Landesgesetz; ohne gelesenes Gesetz gibt es keine Quelle (Definitionssatz, ausgewiesen). -/
theorem rahmen_quelle :
    rahmenquelle .vorarlberg = some .finanzausgleich ∧ rahmenquelle .burgenland = some .landesgesetz ∧
    rahmenquelle .niederoesterreich = none := ⟨rfl, rfl, rfl⟩

/-- Theater mit regelmäßigen Zuschüssen sind in allen fünf gelesenen Ländern im Gesetz befreit; das Ergebnis ist `befreit`, auch bei einem Satz im Rahmen. -/
theorem theater_befreit (l : Land) (h : gelesen l = true) (film : Bool) (gb : Bool) (grundlage satz : Nat) :
    abgabe l ⟨film, some .theaterMitZuschuss, gb⟩ grundlage satz = .befreit := by
  simp [abgabe, befreit, gesetzlichBefreit, h]

/-- GSpG-Ausspielungen sind im Burgenland, in Kärnten, Salzburg und Vorarlberg befreit, in der Steiermark nicht (Grenzfall; die Steiermark nennt nur Theater). -/
theorem gspg_befreit :
    befreit .burgenland ⟨false, some .gspgAusspielung, false⟩ = true ∧ befreit .kaernten ⟨false, some .gspgAusspielung, false⟩ = true ∧
    befreit .salzburg ⟨false, some .gspgAusspielung, false⟩ = true ∧ befreit .vorarlberg ⟨false, some .gspgAusspielung, false⟩ = true ∧
    befreit .steiermark ⟨false, some .gspgAusspielung, false⟩ = false := by decide

/-- Unterricht und Bildung: im Burgenland im Gesetz befreit; in Kärnten, Salzburg und der Steiermark nur, wenn die Gemeinde es bestimmt; in Vorarlberg ebenso (Lesart nach § 1 Abs 3). -/
theorem unterricht_befreiung :
    befreit .burgenland ⟨false, some .unterricht, false⟩ = true ∧
    befreit .kaernten ⟨false, some .unterricht, false⟩ = false ∧ befreit .kaernten ⟨false, some .unterricht, true⟩ = true ∧
    befreit .salzburg ⟨false, some .unterricht, true⟩ = true ∧ befreit .steiermark ⟨false, some .unterricht, true⟩ = true ∧
    befreit .vorarlberg ⟨false, some .unterricht, false⟩ = false ∧ befreit .vorarlberg ⟨false, some .unterricht, true⟩ = true := by decide

/-- Ohne Landesgesetz für Veranstaltungen: Niederösterreich, Oberösterreich, Tirol (nicht gefunden), Wien nicht gelesen; es wird keine Zahl behauptet. -/
theorem nicht_gefunden (v : Veranstaltung) (g s : Nat) :
    abgabe .niederoesterreich v g s = .keinLandesgesetzGefunden ∧ abgabe .oberoesterreich v g s = .keinLandesgesetzGefunden ∧
    abgabe .tirol v g s = .keinLandesgesetzGefunden ∧ abgabe .wien v g s = .nichtGelesen := by
  simp [abgabe, gelesen]

/-- Die Kartensteuer wächst mit der Grundlage und mit dem Satz (Monotonie), in jedem Land. -/
theorem kartenabgabe_monoton (l : Land) {a b s t : Nat} (ha : a ≤ b) (hs : s ≤ t) :
    kartenabgabe l a s ≤ kartenabgabe l b t := by
  have h1 : a * s / 100 ≤ b * t / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul ha hs)
  unfold kartenabgabe
  cases l <;> simp only [] <;> try exact h1
  unfold runde10
  omega

/-- Pauschalrahmen: Kärnten 510 Euro im Monat und 339 Euro je Veranstaltung, Steiermark 440 und 300 Euro; ein Cent mehr ist über dem Rahmen; in den anderen Ländern gibt es keinen Rahmen im gelesenen Wortlaut (`none`, nicht „unbegrenzt“). -/
theorem pauschal_rahmen :
    pauschalImRahmen .kaernten true 51000 = some true ∧ pauschalImRahmen .kaernten true 51001 = some false ∧
    pauschalImRahmen .kaernten false 33900 = some true ∧ pauschalImRahmen .kaernten false 33901 = some false ∧
    pauschalImRahmen .steiermark true 44000 = some true ∧ pauschalImRahmen .steiermark true 44001 = some false ∧
    pauschalImRahmen .steiermark false 30000 = some true ∧ pauschalImRahmen .steiermark false 30001 = some false ∧
    pauschalImRahmen .salzburg true 1 = none := by decide

/-- Die Pauschalgrenze je Veranstaltung ist in Kärnten und der Steiermark niedriger als die im Monat (Befund, Tabelle). -/
theorem pauschal_je_veranstaltung_niedriger (l : Land) (h : l = .kaernten ∨ l = .steiermark) :
    ∀ x y, pauschalHoechst l false = some x → pauschalHoechst l true = some y → x < y := by
  intro x y hx hy
  rcases h with rfl | rfl <;> simp [pauschalHoechst] at hx hy <;> omega

/-- Flächenabgabe: Burgenland 1,05 Euro je angefangene 10 m² (25 m² gleich 3 Einheiten, 3,15 Euro; im Freien 1,57 Euro abgerundet); Salzburg bis 1,34 Euro, ein Cent mehr unzulässig; sonst nicht gelesen. -/
theorem flaeche_beispiele :
    flaechenabgabe .burgenland 25 false 0 = some 315 ∧ flaechenabgabe .burgenland 25 true 0 = some 157 ∧
    flaechenabgabe .salzburg 100 false 134 = some 1340 ∧ flaechenabgabe .salzburg 100 false 135 = none ∧
    flaechenabgabe .kaernten 100 false 100 = none := by decide

/-- Burgenland hat keinen Spielraum bei der Flächenabgabe: der eingegebene Satz ist ohne Bedeutung (Befund, `satz` wirkt nicht). -/
theorem burgenland_flaeche_fest (m2 : Nat) (f : Bool) (s t : Nat) :
    flaechenabgabe .burgenland m2 f s = flaechenabgabe .burgenland m2 f t := by
  simp [flaechenabgabe, flaechensatz]

/-- Freikarten: Burgenland zählt alle 100 Karten; Salzburg lässt bei 100 ausgegebenen Karten bis zu 25 Berufs- und 5 sonstige Freikarten aus (bei 100 ausgegebenen Karten, davon 30 Berufs- und 10 sonstige Freikarten, bleiben 25 und 5 Karten außer Betracht: 70 Karten in der Bemessung); bei 2000 Karten sind es höchstens 50 sonstige (Grenzfall); Kärnten: kein Ergebnis. -/
theorem freikarten_beispiele :
    kartenInBemessung .burgenland 100 30 10 = some 100 ∧ kartenInBemessung .salzburg 100 30 10 = some 70 ∧
    kartenInBemessung .salzburg 2000 0 500 = some 1950 ∧ kartenInBemessung .kaernten 100 30 10 = none := by decide

/-- Salzburg: Die Zahl der Karten in der Bemessung ist höchstens die Zahl der ausgegebenen Karten (obere Schranke). -/
theorem sbg_karten_hoechstens_ausgegeben (a b c x : Nat) (h : kartenInBemessung .salzburg a b c = some x) : x ≤ a := by
  simp only [kartenInBemessung, Option.some.injEq] at h
  omega

end AustrianLawLean.GemeindeAbg.Vergnuegungssteuer
