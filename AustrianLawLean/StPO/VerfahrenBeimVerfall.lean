import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Verfahren beim Verfall, beim erweiterten Verfall und bei der Einziehung (§ 443 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 443 (`NOR40250172`).

Das Modul rechnet **den Weg der Entscheidung** (Abs 1: im Strafurteil, nicht im Beschluss, soweit nichts anderes bestimmt wird), **den Vorbehalt einer gesonderten Entscheidung** (Abs 2: wann er möglich ist, dass ohne Vorbehalt oder Entscheidung die Anordnung nicht mehr zulässig ist, dass der Vorbehalt selbst nicht anfechtbar ist) und **die Anfechtung** (Abs 3: Berufung, Nichtigkeitsbeschwerde für Rechtsfragen nach Z 11, für den Haftungsbeteiligten und die Staatsanwaltschaft; die Nichtigkeit des Unterbleibens nur bei falscher Lösung der Rechtsfrage, bei Ermessen nur Berufung).

Zitate:
* **§ 443 StPO:**
  * § 443 Abs 1: „Über den Verfall, den erweiterten Verfall, die Einziehung und andere vermögensrechtliche Anordnungen (Haftung für Geldstrafen, Verfalls- und Wertersatz) ist im Strafurteil zu entscheiden, soweit in diesem Abschnitt nichts anderes bestimmt wird.“
  * § 443 Abs 2: „Wenn die Ergebnisse des Strafverfahrens weder an sich noch nach Durchführung von Beweisaufnahmen, die die Entscheidung in der Schuld- und Straffrage nicht erheblich verzögern, ausreichen, um über die im Abs. 1 angeführten vermögensrechtlichen Anordnungen verläßlich urteilen zu können, kann ihr Ausspruch durch Beschluß einer gesonderten Entscheidung (§§ 445, 445a) vorbehalten bleiben, außer welchem Falle eine solche Anordnung wegen der betroffenen Vermögenswerte oder Gegenstände nicht mehr zulässig ist.“
  * § 443 Abs 3: „Die Entscheidung über vermögensrechtliche Anordnungen steht, außer im Fall des § 445a, dem Ausspruch über die Strafe gleich und kann zugunsten und zum Nachteil des Verurteilten oder des Haftungsbeteiligten (§§ 64, 444) mit Berufung angefochten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 443: 20 (gelesen: 10). **Weitere 10 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 443, OGH **RS0131448** (`ECLI:AT:OGH0002:2017:RS0131448`, 15Os43/17p; 13Os134/21m; 15Os9/26a (15Os12/26t); 2026-03-25): »Über Konfiskation und Verfall ist im Urteil (§ 260 Abs 1 Z 3 StPO), nicht aber in Beschlussform zu entscheiden.« Gerechnet in `beschlussZulaessig` (über Konfiskation und Verfall ist im Urteil, nicht im Beschluss zu entscheiden; der Rechtssatz ist von 2017, nennt § 260 Abs 1 Z 3 und gilt für das Hauptverfahren; im Beschlusszweig wirkt zusätzlich die Wertung ‚anderes bestimmt‘ des Abs 1, siehe `wegZulaessig`).
* § 443, OGH **RS0130082** (`ECLI:AT:OGH0002:2015:RS0130082`, 12Os28/15g; 2015-05-07): »Die (der Sache nach) bloß verfahrensleitende Verfügung gemäß § 443 Abs 2 StPO, die Sachentscheidung über den Verfall einer gesonderten Entscheidung vorzubehalten, ist nicht abgesondert anfechtbar und nicht Teil des Strafurteils, daher auch nicht mit Nichtigkeitsbeschwerden und/oder Berufung bekämpfbar.« Gerechnet in `anfechtbar` (die verfahrensleitende Verfügung nach Abs 2, die Sachentscheidung einer gesonderten Entscheidung vorzubehalten, ist nicht abgesondert anfechtbar und nicht Teil des Strafurteils).
* § 443, OGH **RS0114233** (`ECLI:AT:OGH0002:2000:RS0114233`, 11Os61/00; 12Os52/03; 13Os4/04; 15Os13/04; 13Os119/04; 11Os129/07s; 11Os114/07k; 14Os90/08d; 14Os170/10x; 11Os13/11p; 14Os128/11x; 11Os121/12x; 13Os120/12i; 15Os136/13h; 11Os31/14i; 15Os58/14i; 12Os65/14x; 15Os152/14p; 13Os142/14b; 11Os67/17p; 13Os100/17f; 11Os48/18w; 11Os154/18h; 12Os93/20y; 14Os125/20v; 14Os111/20k; 12Os62/21s; 15Os87/22s; 15Os8/23z; 14Os126/22v; 13Os71/23z; 15Os52/24x; 15Os68/24z; 15Os57/24g; 14Os15/25z; 15Os143/25f; 14Os73/26f; 2026-09-22): »Zwar sind gemäß § 443 Abs 3 StPO Entscheidungen über die Abschöpfung der Bereicherung mit Berufung zu bekämpfen; Lösungen von Rechtsfragen bei Entscheidungen dieser Art sind jedoch unter dem Gesichtspunkt des § 281 Abs 1 Z 11 StPO zu überprüfen (aM Foregger/Fabrizy StPO8 § 443 Rz 5).« Gerechnet in `nichtigkeitDerAnordnung` (Rechtsfragen bei Entscheidungen über die Abschöpfung der Bereicherung sind unter dem Gesichtspunkt der Z 11 zu überprüfen; der Rechtssatz stellt sich gegen eine Lehrmeinung, die das ausschloss).
* § 443, OGH **RS0090394** (`ECLI:AT:OGH0002:1984:RS0090394`, 9Os177/84; 12os153/84; 10Os145/86; 14Os34/89; 15Os40/95; 13Os48/00; 13Os144/04; 15Os97/21k; 2021-09-15): »Das Unterbleiben eines Einziehungausspruchs ist nichtig, wenn es aus der unrichtigen Lösung der Frage geschah, ob es sich um instrumenta vel producta sceleris handelte. Mit Berufung anzufechten ist das Unterbleiben der Einziehung, wenn es auf die unzutreffende Lösung der (Ermessensfrage) Frage zurückzuführen ist, ob die Einziehung nach der besonderen Beschaffenheit der Gegenstände geboten ist, um der Begehung mit Strafe bedrohter Handlungen entgegenzuwirken.« Gerechnet in `nichtigkeitDerAnordnung` (das Unterbleiben des Einziehungsausspruchs ist nichtig, wenn es aus der unrichtigen Lösung der Frage ‚instrumenta vel producta sceleris‘ geschah; bei der Ermessensfrage der besonderen Beschaffenheit der Gegenstände nur mit Berufung).
* § 443, OGH **RS0090429** (`ECLI:AT:OGH0002:1980:RS0090429`, 13Os46/80; 12Os46/80; 11Os132/82; 14Os141/87; 14Os15/09a; 2009-06-23): »Verfallsausspruch kann im Nichtigkeitsverfahren nur mit Z 11 des § 281 Abs 1 (bzw Z 13 des § 345 Abs 1) StPO bekämpft werden (Im gleichen Sinne: SSt 41/61; EvBl 1972/238, 1974/20; 9 Os 141/70, 10 Os 136/78, 13 Os 14/80).« Gerechnet in `nichtigkeitDerAnordnung` (der Verfallsausspruch kann im Nichtigkeitsverfahren nur mit Z 11 bekämpft werden; der Rechtssatz ist von 1980 und wird bis 2009 bestätigt, bei der Fassung zum Verfall vor der Neuordnung der vermögensrechtlichen Anordnungen: der Wortlaut des früheren Textes wurde nicht abgerufen: Lesart als Eingabe).
* § 443, OGH **RS0133577** (`ECLI:AT:OGH0002:2021:RS0133577`, 14Os111/20k; 2021-02-18): »Zwar sind gemäß § 443 Abs 3 StPO Entscheidungen (unter anderem) über den Verfall von Vermögenswerten mit Berufung zu bekämpfen; soweit die Entscheidung über die ‑ dem Ausspruch über die Strafe gleichstehende ‑ vermögensrechtliche Anordnung betroffen ist, lässt der Oberste Gerichtshof nach ständiger Rechtsprechung aber auch eine Anfechtung mit Nichtigkeitsbeschwerde zu. Nach Maßgabe des Anfechtungsrahmens nach § 443 Abs 3 StPO wird dieses Recht nicht nur dem Haftungsbeteiligten selbst, sondern auch der Staatsanwaltschaft eingeräumt, die solcherart Nichtigkeit zugunsten aber auch zum Nachteil des Haftungsbeteiligten geltend machen kann.« Gerechnet in `nichtigkeitsbeschwerdeBerechtigt` (neben der Berufung lässt der Oberste Gerichtshof die Nichtigkeitsbeschwerde zu, auch für den Haftungsbeteiligten und die Staatsanwaltschaft, zugunsten und zum Nachteil des Haftungsbeteiligten).
* § 443, OGH **RS0134799** (`ECLI:AT:OGH0002:2024:RS0134799`, 11Os9/24v; 13Os107/24w (13Os108/24t); 2025-01-22): »Ein in jeder Hinsicht unbestimmter (und daher nicht vollziehbarer) Verfallsausspruch kann (zwar zum Nachteil, aber) nicht zugunsten des Angeklagten bekämpft werden.« Gerechnet in `zugunstenAnfechtbar` (ein in jeder Hinsicht unbestimmter Verfallsausspruch kann nicht zugunsten des Angeklagten bekämpft werden).
* § 443, OGH **RS0134391** (`ECLI:AT:OGH0002:2023:RS0134391`, 11Os43/23t; 14Os73/23a; 11Os9/24v; 11Os45/24p; 11Os97/24k; 13Os86/24g; 13Os107/24w (13Os108/24t); 11Os149/24g; 13Os39/25x (13Os40/25v); 11Os83/25b (11Os84/25z; 11Os85/25x); 11Os130/25i; 12Os82/26i; 11Os29/26p; 2026-08-25): »Der Ausspruch einer vermögensrechtlichen Anordnung (§ 260 Abs 1 Z 3 iVm § 433 Abs 3 StPO) ist so klar und bestimmt zu fassen, dass über deren Zuordnung zu einer von ihr betroffenen Person und über ihren Vollzug kein Zweifel entstehen kann.« Gerechnet in `ausspruchMangelhaft` (die vermögensrechtliche Anordnung ist so klar und bestimmt zu fassen, dass über Zuordnung und Vollzug kein Zweifel besteht; der Mangel besteht, wenn eines von beiden zweifelhaft ist).
* § 443, OGH **RS0117920** (`ECLI:AT:OGH0002:2003:RS0117920`, 15Os72/03; 15Os55/15z; 15Os155/15f; 15Os146/17k; 14Os54/18z; 13Os96/18v; 14Os117/18i; 11Os22/19y; 11Os65/19x; 12Os142/20d; 14Os1/21k; 12Os103/21w; 15Os117/22b; 15Os5/23h; 12Os39/24p; 13Os7/25s; 15Os102/25a; 15Os105/25t; 13Os118/25i (13Os119/25m); 11Os11/26s; 15Os31/26m; 11Os52/26w; 15Os33/26f; 14Os69/26t; 13Os46/26b; 2026-09-23): »Wird das Urteil im Ausspruch über das Unterbleiben der Abschöpfung der Bereicherung aufgehoben und die Sache lediglich insoweit zu neuer Verhandlung und Entscheidung an das Erstgericht verwiesen, so ist dieses Verfahren in sinngemäßer Anwendung der §§ 443 Abs 2, 445 Abs 2 StPO unter Beachtung des § 68 Abs 2 StPO von dem als Einzelrichter zuständigen Vorsitzenden des Schöffengerichtes zu führen.« Gerechnet in `neuesVerfahrenFuehrt` (bei Aufhebung lediglich im Ausspruch über das Unterbleiben der Abschöpfung ist das Verfahren vom Vorsitzenden des Schöffengerichts als Einzelrichter zu führen, in sinngemäßer Anwendung der §§ 443 Abs 2, 445 Abs 2).

Gelesen und nicht übernommen:
* **§ 443:** RS0131562 (der Verfall kann auch von Amts wegen ausgesprochen werden, keine betragsmäßige Bindung an den Antrag: Negativaussage ohne Bedingung).

## Spannungen

**Rechtsprechung gegen Lehre:** RS0114233 stellt sich ausdrücklich gegen eine Lehrmeinung (Foregger/Fabrizy), nach der Rechtsfragen bei der Abschöpfung der Bereicherung nur mit Berufung zu bekämpfen seien; das Modell folgt dem Rechtssatz (Nichtigkeitsbeschwerde nach Z 11 für Rechtsfragen), der selbst den Wortlaut des Abs 3 (‚mit Berufung‘) ergänzt.

**Zu Abs 3 gegen RS0133577 und RS0090429:** Der Wortlaut des Abs 3 nennt die Berufung (‚mit Berufung angefochten werden‘, ohne ‚nur‘); der Rechtssatz RS0133577 lässt zusätzlich die Nichtigkeitsbeschwerde zu, RS0090429 beschränkt sie für den Verfall auf Z 11. Das Modell rechnet beide als Ergänzung des Textes und führt die Rechtsprechungs-Lesart in der Anfechtung mit (die Anfechtung der Entscheidung mit Nichtigkeitsbeschwerde folgt der Berechtigung nach RS0133577), nicht als offen: Der Wortlaut sagt zur Nichtigkeitsbeschwerde nichts.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit in diesem Abschnitt nichts anderes bestimmt wird‘ (Abs 1):** ‚soweit‘ ist keine harte Grenze; das Modell rechnet die Regel als hinreichend, ‚anderes bestimmt‘ als Wertung, und lässt sie in beiden Wegen wirken: Im Strafurteil gilt die Regel nur, wenn nichts anderes bestimmt ist; im Beschluss ist Verfall und Konfiskation nach RS0131448 ausgeschlossen (Hauptverfahren), aber nur, wenn nichts anderes bestimmt ist (etwa der Vorbehalt nach Abs 2 mit der gesonderten Entscheidung): Ist anderes bestimmt, sagt Abs 1 zum Beschluss nichts (nicht geregelt); ist es offen, bleibt der Beschluss bei Verfall und Konfiskation offen.
* **‚nicht erheblich verzögern‘ (Abs 2):** Wertung als Eingabe.
* **‚außer welchem Falle … nicht mehr zulässig‘ (Abs 2):** Notwendige Bedingung der späteren Anordnung: Ohne Entscheidung im Urteil und ohne Vorbehalt ist sie nicht mehr zulässig; sind sie gegeben, folgt daraus allein nichts.
* **‚außer im Fall des § 445a‘ (Abs 3):** Das Modell nimmt den Fall des § 445a als Eingabe.

## Befunde

* **Entscheidungsweg (`weg_beispiele`, `weg_beschluss_nur_ohne_anderes`):** Urteil in der Regel; Beschluss bei Verfall und Konfiskation ausgeschlossen, solange nichts anderes bestimmt ist (bei anderem Bestimmten nicht geregelt, bei offener Wertung offen).
* **Vorbehalt (`vorbehalt_beispiele`, `ohne_vorbehalt_nicht_mehr`):** Möglich, wenn die Ergebnisse nicht ausreichen; sonst nicht; ohne Entscheidung und ohne Vorbehalt nicht mehr zulässig.
* **Anfechtung (`anfechtung_beispiele`, `vorbehalt_nie_anfechtbar`, `nichtigkeitsbeschwerde_wie_berechtigung`, `nichtigkeit_beispiele`):** Der Vorbehalt nie; die Entscheidung mit Berufung, mit Nichtigkeitsbeschwerde nach der Berechtigung (RS0133577); Rechtsfragen mit Z 11; das Ermessen nur mit Berufung.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 30 Mutanten, 22 gültig, 21 getötet, 1 überlebt, 8 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.und` in `vorbehaltMoeglich` (gleichwertig). Sätze ohne brechenden Mutanten des Werkzeugs: `weg_beschluss_nur_ohne_anderes`, `vorbehalt_nie_anfechtbar`; für `wegZulaessig` und `nichtigkeitsbeschwerdeBerechtigt` hat das Werkzeug keinen gültigen Mutanten. Fünf gezielte Mutanten an `beschlussZulaessig` (zwei), `wegZulaessig` (Beschluss ohne ‚anderes bestimmt‘) und `anfechtbar` (Berechtigung ignoriert, Fall des § 445a negiert) wurden getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der Anordnungen selbst (siehe `StGB.VerfallEinziehung`) und das gesonderte Verfahren nach §§ 445 und 445a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 443 StPO, §§ 445, 445a StPO, § 281 Abs 1 Z 11 StPO, OGH RS0131448, RS0130082, RS0133577 | `weg_beispiele`, `vorbehalt_beispiele`, `ohne_vorbehalt_nicht_mehr`, `anfechtung_beispiele`, `vorbehalt_nie_anfechtbar`, `nichtigkeit_beispiele`

namespace AustrianLawLean.StPO.VerfahrenBeimVerfall

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Weg der Entscheidung -/

/-- Die vermögensrechtlichen Anordnungen des Abs 1. -/
inductive Anordnung where
  | verfall
  | erweiterterVerfall
  | einziehung
  | konfiskation
  | haftungFuerGeldstrafe
  | wertersatz
  deriving DecidableEq, Repr

/-- Der Weg, auf dem entschieden wird. -/
inductive Weg where
  | strafurteil
  | beschluss
  deriving DecidableEq, Repr

/-- § 443 Abs 1 und RS0131448: Über Verfall und Konfiskation ist im Urteil, nicht im Beschluss zu entscheiden (`ausgeschlossen`); für die übrigen Anordnungen sagt der Rechtssatz nichts (nicht geregelt). Das gilt nach Abs 1 nur, soweit in diesem Abschnitt nichts anderes bestimmt wird: Ist anderes bestimmt, sagt Abs 1 zum Beschluss nichts (nicht geregelt); ist es offen und wäre der Beschluss sonst ausgeschlossen, ist das Ergebnis offen.
    * @key p443/abs1 -/
def beschlussZulaessig (a : Anordnung) (anderesBestimmt : Wertung) : Ausgang :=
  let nachRechtssatz : Ausgang :=
    match a with
    | .verfall | .konfiskation => .ausgeschlossen
    | .erweiterterVerfall | .einziehung | .haftungFuerGeldstrafe | .wertersatz => .nichtGeregelt
  match anderesBestimmt with
  | .nein => nachRechtssatz
  | .ja => .nichtGeregelt
  | .offen => if nachRechtssatz = .ausgeschlossen then .offen else .nichtGeregelt

/-- Die Entscheidung im Strafurteil: Regel nach Abs 1 (hinreichend: `besteht`, wenn nichts anderes bestimmt ist); bei Beschluss nach `beschlussZulaessig`. Die Wertung ‚anderes bestimmt‘ wirkt in beiden Wegen.
    * @key p443/abs1 -/
def wegZulaessig (a : Anordnung) (w : Weg) (anderesBestimmt : Wertung) : Ausgang :=
  match w with
  | .strafurteil => vonWertungHinreichend (Wertung.nicht anderesBestimmt)
  | .beschluss => beschlussZulaessig a anderesBestimmt

/-- Beispiele zum Weg (beidseitig, in beiden Wegen mit der Wertung ‚anderes bestimmt‘). -/
theorem weg_beispiele :
    wegZulaessig .verfall .strafurteil .nein = .besteht ∧ wegZulaessig .verfall .strafurteil .ja = .nichtGeregelt ∧
    wegZulaessig .verfall .strafurteil .offen = .offen ∧
    wegZulaessig .verfall .beschluss .nein = .ausgeschlossen ∧ wegZulaessig .konfiskation .beschluss .nein = .ausgeschlossen ∧
    wegZulaessig .verfall .beschluss .ja = .nichtGeregelt ∧ wegZulaessig .konfiskation .beschluss .ja = .nichtGeregelt ∧
    wegZulaessig .verfall .beschluss .offen = .offen ∧ wegZulaessig .konfiskation .beschluss .offen = .offen ∧
    wegZulaessig .einziehung .beschluss .nein = .nichtGeregelt ∧ wegZulaessig .wertersatz .beschluss .nein = .nichtGeregelt ∧
    wegZulaessig .einziehung .beschluss .offen = .nichtGeregelt := by
  decide

/-- Der Beschluss ist bei Verfall und Konfiskation nur dann ausgeschlossen, wenn nichts anderes bestimmt ist (Allsatz über Anordnung und Wertung): Ist anderes bestimmt oder offen, bleibt das Ergebnis nicht ausgeschlossen. -/
theorem weg_beschluss_nur_ohne_anderes (a : Anordnung) (w : Wertung) (h : wegZulaessig a .beschluss w = .ausgeschlossen) : w = .nein := by
  cases a <;> cases w <;> simp_all [wegZulaessig, beschlussZulaessig]

/-! ## Abs 2: Vorbehalt -/

/-- § 443 Abs 2 (erster Teil): Reichen die Ergebnisse des Strafverfahrens weder an sich noch nach Beweisaufnahmen, die die Entscheidung in der Schuld- und Straffrage nicht erheblich verzögern, aus, um verlässlich zu urteilen, kann der Ausspruch durch Beschluss einer gesonderten Entscheidung vorbehalten bleiben (Ermächtigung, hinreichend: ja `besteht`, nein nicht geregelt, offen offen).
    * @key p443/abs2 -/
def vorbehaltMoeglich (reichtAnSichAus reichtNachZumutbarerBeweisaufnahmeAus : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.nicht reichtAnSichAus) (Wertung.nicht reichtNachZumutbarerBeweisaufnahmeAus))

/-- § 443 Abs 2 (zweiter Teil): ‚außer welchem Falle eine solche Anordnung wegen der betroffenen Vermögenswerte oder Gegenstände nicht mehr zulässig ist‘: Eine spätere Anordnung ist nur zulässig, wenn sie im Urteil ergangen oder vorbehalten ist (notwendige Bedingung); sind beide gegeben, folgt daraus allein nichts (`nichtGeregelt`).
    * @key p443/abs2 -/
def spaetereAnordnungZulaessig (imUrteilEntschieden vorbehalten : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (imUrteilEntschieden || vorbehalten))

/-- Ohne Entscheidung im Urteil und ohne Vorbehalt ist die Anordnung nicht mehr zulässig (Allsatz). -/
theorem ohne_vorbehalt_nicht_mehr : spaetereAnordnungZulaessig false false = .ausgeschlossen := rfl

/-- Beispiele zum Vorbehalt (beidseitig). -/
theorem vorbehalt_beispiele :
    vorbehaltMoeglich .nein .nein = .besteht ∧ vorbehaltMoeglich .ja .nein = .nichtGeregelt ∧ vorbehaltMoeglich .nein .ja = .nichtGeregelt ∧
    vorbehaltMoeglich .offen .nein = .offen ∧ vorbehaltMoeglich .nein .offen = .offen ∧
    spaetereAnordnungZulaessig true false = .nichtGeregelt ∧ spaetereAnordnungZulaessig false true = .nichtGeregelt ∧
    spaetereAnordnungZulaessig false false = .ausgeschlossen := by
  decide

/-! ## Abs 3: Anfechtung -/

/-- Der Gegenstand der Anfechtung. -/
inductive Gegenstand where
  /-- Die verfahrensleitende Verfügung, die Sachentscheidung vorzubehalten (Abs 2). -/
  | vorbehalt
  /-- Die Entscheidung über die vermögensrechtliche Anordnung. -/
  | entscheidung
  deriving DecidableEq, Repr

/-- Der Weg der Anfechtung. -/
inductive Anfechtung where
  | abgesondert
  | nichtigkeitsbeschwerde
  | berufung
  deriving DecidableEq, Repr

/-- Wer die Nichtigkeitsbeschwerde ergreifen darf. -/
inductive Berechtigter where
  | verurteilter
  | haftungsbeteiligter
  | staatsanwaltschaft
  | andere
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0133577) zu § 443 Abs 3: Der Oberste Gerichtshof lässt die Nichtigkeitsbeschwerde nach Maßgabe des Anfechtungsrahmens zu, nicht nur für den Haftungsbeteiligten, sondern auch für die Staatsanwaltschaft (zugunsten und zum Nachteil des Haftungsbeteiligten) und für den Verurteilten: `besteht`; für andere nicht geregelt.
    * Rechtsprechung zu § 443. -/
def nichtigkeitsbeschwerdeBerechtigt (b : Berechtigter) : Ausgang :=
  match b with
  | .verurteilter | .haftungsbeteiligter | .staatsanwaltschaft => .besteht
  | .andere => .nichtGeregelt

/-- § 443 Abs 3 Satz 1, RS0130082 und RS0133577: Die Entscheidung über vermögensrechtliche Anordnungen steht, außer im Fall des § 445a, dem Ausspruch über die Strafe gleich und kann mit Berufung angefochten werden (`besteht`, außer im Fall des § 445a: nicht geregelt); mit Nichtigkeitsbeschwerde nach der Berechtigung der Rechtsprechung (`nichtigkeitsbeschwerdeBerechtigt`, im Fall des § 445a nicht geregelt); die abgesonderte Anfechtung der Entscheidung ist nicht geregelt. Der Vorbehalt nach Abs 2 ist nicht abgesondert anfechtbar und nicht mit Nichtigkeitsbeschwerde oder Berufung bekämpfbar (`ausgeschlossen`).
    * @key p443/abs3 -/
def anfechtbar (g : Gegenstand) (w : Anfechtung) (fall445a : Bool) (b : Berechtigter) : Ausgang :=
  match g, w with
  | .vorbehalt, _ => .ausgeschlossen
  | .entscheidung, .berufung => if fall445a then .nichtGeregelt else .besteht
  | .entscheidung, .nichtigkeitsbeschwerde => if fall445a then .nichtGeregelt else nichtigkeitsbeschwerdeBerechtigt b
  | .entscheidung, .abgesondert => .nichtGeregelt

/-- Der Vorbehalt ist auf keinem Weg anfechtbar (Allsatz). -/
theorem vorbehalt_nie_anfechtbar (w : Anfechtung) (f : Bool) (b : Berechtigter) : anfechtbar .vorbehalt w f b = .ausgeschlossen := by
  cases w <;> rfl

/-- Brücke (Allsatz): Die Anfechtung der Entscheidung mit Nichtigkeitsbeschwerde folgt außerhalb des Falls des § 445a der Berechtigung nach RS0133577. -/
theorem nichtigkeitsbeschwerde_wie_berechtigung (b : Berechtigter) :
    anfechtbar .entscheidung .nichtigkeitsbeschwerde false b = nichtigkeitsbeschwerdeBerechtigt b := rfl

/-- Die Art der Frage, deren Lösung angegriffen wird. -/
inductive Fragenart where
  | rechtsfrage
  | ermessen
  deriving DecidableEq, Repr

/-- Der Nichtigkeitsgrund, der geltend gemacht wird. -/
inductive Grund where
  | z11
  | anderer
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0114233, RS0090394, RS0090429) zu § 443 Abs 3: Rechtsfragen bei der vermögensrechtlichen Anordnung sind unter dem Gesichtspunkt der Z 11 zu überprüfen (`besteht`); die Ermessensfrage (etwa die besondere Beschaffenheit der Gegenstände) ist nur mit Berufung zu bekämpfen (Nichtigkeit `ausgeschlossen`); der Verfallsausspruch kann im Nichtigkeitsverfahren nur mit Z 11 bekämpft werden (ein anderer Grund `ausgeschlossen`, Lesart als Eingabe: nein nicht geregelt, offen offen); sonst nicht geregelt.
    * Rechtsprechung zu § 443. -/
def nichtigkeitDerAnordnung (a : Anordnung) (g : Grund) (f : Fragenart) (rs0090429Gilt : Wertung) : Ausgang :=
  match g with
  | .z11 => (match f with | .rechtsfrage => .besteht | .ermessen => .ausgeschlossen)
  | .anderer =>
    if a = .verfall then (match rs0090429Gilt with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)
    else .nichtGeregelt

/-- Rechtsprechung (RS0134799) zu § 443: Ein in jeder Hinsicht unbestimmter, nicht vollziehbarer Verfallsausspruch kann zwar zum Nachteil, nicht aber zugunsten des Angeklagten bekämpft werden (`ausgeschlossen` zugunsten; sonst nicht geregelt).
    * Rechtsprechung zu § 443. -/
def zugunstenAnfechtbar (a : Anordnung) (inJederHinsichtUnbestimmt : Bool) : Ausgang :=
  if a = .verfall && inJederHinsichtUnbestimmt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0134391) zu § 443: Der Ausspruch ist so klar und bestimmt zu fassen, dass über die Zuordnung zu einer betroffenen Person und über den Vollzug kein Zweifel entsteht; ist eines von beiden zweifelhaft, `besteht` der Mangel (`besteht` heißt hier ‚Mangel liegt vor‘, nicht ‚Ausspruch genügt‘); sonst nicht geregelt.
    * Rechtsprechung zu § 443. -/
def ausspruchMangelhaft (zuordnungZweifelsfrei vollzugZweifelsfrei : Bool) : Ausgang :=
  if !zuordnungZweifelsfrei || !vollzugZweifelsfrei then .besteht else .nichtGeregelt

/-- Der führende Richter nach Aufhebung. -/
inductive Richter where
  | einzelrichterVorsitzenderDesSchoeffengerichts
  | wieBisher
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0117920) zu § 443: Wird das Urteil lediglich im Ausspruch über das Unterbleiben der Abschöpfung der Bereicherung aufgehoben und die Sache insoweit zurückverwiesen, ist das Verfahren in sinngemäßer Anwendung der §§ 443 Abs 2, 445 Abs 2 vom Vorsitzenden des Schöffengerichts als Einzelrichter zu führen (nur beim Schöffengericht; sonst nicht geregelt).
    * Rechtsprechung zu § 443. -/
def neuesVerfahrenFuehrt (nurUnterbleibenDerAbschoepfungAufgehoben : Bool) (g : Hauptverfahrensgericht) : Ausgang :=
  if nurUnterbleibenDerAbschoepfungAufgehoben && g = .schoeffengericht then .besteht else .nichtGeregelt

/-- Beispiele zur Anfechtung (beidseitig). -/
theorem anfechtung_beispiele :
    anfechtbar .entscheidung .berufung false .andere = .besteht ∧ anfechtbar .entscheidung .berufung true .andere = .nichtGeregelt ∧
    anfechtbar .entscheidung .abgesondert false .staatsanwaltschaft = .nichtGeregelt ∧ anfechtbar .vorbehalt .berufung false .verurteilter = .ausgeschlossen ∧
    anfechtbar .entscheidung .nichtigkeitsbeschwerde false .haftungsbeteiligter = .besteht ∧ anfechtbar .entscheidung .nichtigkeitsbeschwerde false .staatsanwaltschaft = .besteht ∧
    anfechtbar .entscheidung .nichtigkeitsbeschwerde false .andere = .nichtGeregelt ∧ anfechtbar .entscheidung .nichtigkeitsbeschwerde true .verurteilter = .nichtGeregelt ∧
    nichtigkeitsbeschwerdeBerechtigt .haftungsbeteiligter = .besteht ∧ nichtigkeitsbeschwerdeBerechtigt .staatsanwaltschaft = .besteht ∧
    nichtigkeitsbeschwerdeBerechtigt .verurteilter = .besteht ∧ nichtigkeitsbeschwerdeBerechtigt .andere = .nichtGeregelt ∧
    zugunstenAnfechtbar .verfall true = .ausgeschlossen ∧ zugunstenAnfechtbar .verfall false = .nichtGeregelt ∧
    zugunstenAnfechtbar .einziehung true = .nichtGeregelt ∧
    ausspruchMangelhaft false true = .besteht ∧ ausspruchMangelhaft true false = .besteht ∧ ausspruchMangelhaft true true = .nichtGeregelt ∧
    neuesVerfahrenFuehrt true .schoeffengericht = .besteht ∧ neuesVerfahrenFuehrt true .bezirksgericht = .nichtGeregelt ∧
    neuesVerfahrenFuehrt false .schoeffengericht = .nichtGeregelt := by
  decide

/-- Beispiele zur Nichtigkeit (beidseitig): Rechtsfrage mit Z 11; Ermessen nur Berufung; anderer Grund beim Verfall nach Lesart. -/
theorem nichtigkeit_beispiele :
    nichtigkeitDerAnordnung .einziehung .z11 .rechtsfrage .nein = .besteht ∧ nichtigkeitDerAnordnung .einziehung .z11 .ermessen .nein = .ausgeschlossen ∧
    nichtigkeitDerAnordnung .verfall .anderer .rechtsfrage .ja = .ausgeschlossen ∧ nichtigkeitDerAnordnung .verfall .anderer .rechtsfrage .nein = .nichtGeregelt ∧
    nichtigkeitDerAnordnung .verfall .anderer .rechtsfrage .offen = .offen ∧ nichtigkeitDerAnordnung .einziehung .anderer .rechtsfrage .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerfahrenBeimVerfall
