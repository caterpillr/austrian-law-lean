import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Aufnahme (§§ 2 bis 4a, 7, 9b, 15)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
28. Dezember 2026.

**§ 2 GVBG (LST40027476, in Kraft seit 14. Oktober 2020).** Abs 1 lit b bis f: „das vollendete 18. Lebensjahr;“, „die volle
Handlungsfähigkeit; Minderjährige können jedoch mit Zustimmung ihres gesetzlichen Vertreters aufgenommen werden;“, „die
allgemeine Eignung für den Dienst, für den sie aufgenommen werden, und die Erfüllung der mit besonderen Vorschriften
festgesetzten Bedingungen;“, „einwandfreies Vorleben,“ und „weder ein Ausschließungsgrund (§ 3) noch ein Aufnahmehindernis
(§ 4) besteht.“ Abs 1a: Zur Eignung gehört die deutsche Sprache „in dem für die vorgesehene Verwendung notwendigen Ausmaß“; die
Strafregisterauskunft darf „nicht älter als ein Monat“ sein. Abs 2: „In besonders begründeten Ausnahmefällen kann der
Gemeinderat von den im Abs. 1 lit. a und b festgesetzten Voraussetzungen Nachsicht erteilen.“

**§ 3 GVBG (LST40027478).** Abs 1 Z 1: ausgeschlossen sind Personen, „die zur Erlangung eines öffentlichen Amtes oder Dienstes
unfähig sind“, sowie die „wegen eines Verbrechens überhaupt oder wegen eines Vergehens oder einer Übertretung aus Gewinnsucht
oder gegen die öffentliche Sittlichkeit verurteilt worden sind“. Z 2: Entlassung aus einem öffentlichen Dienstverhältnis auf
Grund eines Strafurteils oder Disziplinarerkenntnisses. Z 3: beschränkte Handlungsfähigkeit „aus einem anderen Grund als dem
der Minderjährigkeit“. Abs 2: Zu entlassen ist, wer die Aufnahme „durch Vorweis ungültiger
Dokumente oder durch Verschweigung von Umständen erschlichen hat, die nach Abs. 1 die Aufnahme ausschließen“.

**§ 4 GVBG (LST40027479).** Abs 1: Ehegatte, Verwandte in gerader Linie, „Seitenverwandte und Verschwägerte bis zum dritten
Grad“ und Wahlverwandte eines Gemeindeorgans dürfen nicht aufgenommen werden, wenn sie diesem „dienstlich unmittelbar über- oder
untergeordnet“ oder seiner unmittelbaren Kontrolle unterstellt wären. Abs 2: Entsteht das Hindernis später, ist durch Versetzung
abzuhelfen; sonst hat der Bürgermeister dafür zu sorgen, dass die dienstlichen Belange nicht beeinträchtigt werden. Abs 3: „Ein
Mitglied des Gemeinderates kann während seiner Funktionsdauer in der betreffenden Gemeinde nicht als Vertragsbediensteter
aufgenommen werden.“ **§ 4a GVBG (LST40027480):** Verwendungen mit hoheitlichen Aufgaben und der Wahrnehmung allgemeiner Belange des Staates „sind österreichischen Staatsbürgern zuzuweisen.“

**§ 7 GVBG (LST40027483).** Abs 2: Bei Verzug tritt der Dienstvertrag außer Kraft, „es sei denn, dass innerhalb von 2 Wochen,
gerechnet von dem für den Dienstantritt vertraglich vorgesehenen Tag bzw. vom letzten Tag der für den Dienstantritt
vorgesehenen Frist, die Säumnis ausreichend gerechtfertigt worden ist.“ Abs 4: Zeiten vor dem 18. Geburtstag zählen für von der
Dienstdauer abhängige Rechte „nur in den Fällen der §§ 24, 26, 27 und 38“.

**§ 9b GVBG (LST40027487, in Kraft seit 14. Oktober 2020).** Abs 3: Die nicht bestandene Dienstprüfung „kann sie zweimal innerhalb
von zwei Jahren ab dem ersten Antreten zur Dienstprüfung wiederholt werden.“ Abs 4: „ein einmaliger Anspruch auf Sonderurlaub im
Ausmaß von 20 Wochenstunden, bei Teilzeitbeschäftigten im entsprechenden Ausmaß.“

**§ 15 GVBG (LST40027493, in Kraft seit 25. September 2010):** Jede Änderung des Personenstandes ist „binnen zwei Wochen unter
Vorlage der entsprechenden Urkunden anzuzeigen.“

## Geltungsbeginn

§§ 2 Abs 1a, 7 Abs 5 und 9b stehen in der seit dem 14. Oktober 2020 geltenden Fassung (§ 43 Abs 17, LGBl. Nr. 90/2020). Die
Funktionen mit Datumsprüfung (`darfAufgenommenWerden`, `wiederholungZulaessig`, `anzeigeRechtzeitig`) rechnen ab diesem Tag
und geben davor `none`; die übrigen nehmen kein Datum und gelten für die geltende Fassung. Für §§ 3, 4, 4a, 7 Abs 2 und 4 und 15
nennt § 43 keine spätere Änderung oder ein früheres Datum (§ 4a: 1. Jänner 1994, § 43 Abs 10; § 15: 25. September 2010,
§ 43 Abs 14). Frühere Fassungen sind nicht gelesen.

## Lesarten

* **Nachsicht und § 4a:** § 2 Abs 2 erlaubt Nachsicht von lit a, § 4a sagt „ausschließlich“ Österreichern zuzuweisen. Ob die
  Nachsicht bei einer hoheitlichen Verwendung wirkt, ist offen.
* **18. Lebensjahr:** ab Beginn des Geburtstags (§§ 902 und 903 ABGB); nach einem Geburtstag am 29. Februar im Gemeinjahr am
  28. Februar.
* **§ 2 Abs 1 lit b und c:** Das Modell verlangt das Alter neben der Zustimmung. Die Gegenlesart versteht lit c Satz 2 als
  Ausnahme auch von lit b (`darfNachGegenlesart`; der Unterschied: `minderjaehrige_lesarten_verschieden`).
* **§ 3 Abs 2:** Der Relativsatz ‚die nach Abs. 1 die Aufnahme ausschließen‘ gehört nach dem Satzbau nur zu den verschwiegenen
  Umständen; die Erschleichung mit ungültigen Dokumenten führt ohne weiteres zur Entlassung. Die Gegenlesart verlangt auch dort
  einen Grund nach Abs 1.
* **Verschwägerte:** „bis zum dritten Grad“ gilt für Seitenverwandte und Verschwägerte.
* **Fristen:** Welche Verschiebung das Ende einer Frist des § 7 Abs 2, § 9b Abs 3 oder § 15 trifft, ist Parameter (`Fristende.Regel`).
* **Sonderurlaub:** „20 Wochenstunden“ als Gesamtausmaß von 20 Stunden bei Vollzeit.
* **Strafregisterauskunft:** Am Tag, der dem Ausstellungstag im Folgemonat entspricht (`Datum.plusMonate`), ist sie noch nicht
  älter als ein Monat.
* **Getilgte Verurteilung:** Das Tilgungsgesetz 1972 ist nicht gelesen; eine getilgte Verurteilung ist offen.

## Rechtsprechung

Abfrage (RIS, 28. 12. 2026) nach Rechtssätzen mit der Norm ‚Stmk GVBG‘: Justiz 1 Treffer (RS0131949, zu § 8, keine Aussage zu
den hier modellierten Paragraphen), VwGH und VfGH keine. Wortsuchen und das Landesverwaltungsgericht wurden nicht abgefragt.

## Befunde

* **Minderjährige (`minderjaehrige_nur_mit_nachsicht`, Lesart):** Die Klausel über die Zustimmung des gesetzlichen Vertreters wirkt nur,
  wenn der Gemeinderat vom Mindestalter Nachsicht erteilt hat, weil lit b das vollendete 18. Lebensjahr verlangt.
* **Dienstprüfung (`keine_dritte_wiederholung`):** Nach zwei Wiederholungen ist bei einem Antreten ab dem 14. Oktober 2020 keine weitere zulässig.

## Nicht modelliert

* § 2a (Anerkennung von Berufsqualifikationen, Verweis auf das StGAB), § 5 (Entlohnungsstufe und Ermessen; der freie
  Dienstposten ist Eingabe), § 6 (Übernahme innerhalb der Gemeinde).
* Ob Eignung, Vorleben und Deutschkenntnisse vorliegen (Wertungen); welche „besonderen Vorschriften“ Bedingungen festsetzen.
* § 7 Abs 1, 3 und 5 (Vorrückungsstichtag nach dem Recht der Landesvertragsbediensteten); ob § 7 Abs 4 dem Unionsrecht
  entspricht, ist nicht geprüft.
* § 9b Abs 1 und 2 (Inhalt der Prüfung, Ersetzung durch vergleichbare Prüfungen).
@nicht-modelliert 20001642/p7/abs1: Beginn laut Dienstvertrag, Eingabe.
@nicht-modelliert 20001642/p7/abs3: Militärdienst als Dienstzeit, ohne Rechnung in diesem Modul.
@nicht-modelliert 20001642/p7/abs5: Vorrückungsstichtag nach dem Recht der Landesvertragsbediensteten.
@nicht-modelliert 20001642/p9b/abs1: Ziel und Teile der Prüfung.
@nicht-modelliert 20001642/p9b/abs2: Wirkung und Ersetzung durch vergleichbare Prüfungen, Tatsache.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4a, 7, 9b, 15 GVBG (Steiermark) | `minderjaehrige_nur_mit_nachsicht`, `verurteilung_verbrechen_schliesst_aus`, `keine_dritte_wiederholung`

namespace AustrianLawLean.StmkGVBG.Aufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag, für den das Modul rechnet (LGBl. Nr. 90/2020). -/
def seit2020 : Datum := ⟨2020, 10, 14⟩

/-! ## Staatsangehörigkeit und Alter (§ 2 Abs 1 lit a und b, § 4a) -/

/-- § 2 Abs 1 lit a: Staatsangehörigkeit der sich bewerbenden Person. -/
inductive Staat where
  /-- Österreichische Staatsbürgerschaft. -/
  | oesterreich
  /-- Angehörige eines Landes, dem Österreich im Rahmen der Europäischen Integration denselben Berufszugang gewähren muss. -/
  | gleichgestellt
  /-- Sonstige. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Abs 1 lit a und Abs 2 mit § 4a: Erfüllt die Staatsangehörigkeit die Voraussetzung? `hoheitlich`: Verwendung nach § 4a.

@key 20001642/p2/abs1
@key 20001642/p4a -/
def staatsangehoerigkeit (s : Staat) (hoheitlich nachsicht : Bool) : Wertung :=
  match s, hoheitlich, nachsicht with
  | .oesterreich, _, _ => .ja
  | _, true, true => .offen
  | _, true, false => .nein
  | .gleichgestellt, false, _ => .ja
  | .sonstige, false, true => .ja
  | .sonstige, false, false => .nein

/-- § 2 Abs 1 lit b: Ist das 18. Lebensjahr am `stichtag` vollendet? Nach §§ 902 und 903 ABGB ab Beginn des Geburtstags; nach
einem Geburtstag am 29. Februar im Gemeinjahr am 28. Februar (`Datum.vollendetAmAnfang`).

@key 20001642/p2/abs1 -/
def achtzehnErreicht (geburt stichtag : Datum) : Bool := Datum.vollendetAmAnfang geburt stichtag 18

/-- § 2 Abs 1 lit c: volle Handlungsfähigkeit; bei Minderjährigen die Zustimmung des gesetzlichen Vertreters.

@key 20001642/p2/abs1 -/
def handlungsfaehigkeit (volljaehrig : Bool) (voll : Wertung) (zustimmungVertreter : Bool) : Wertung :=
  if volljaehrig then voll else Wertung.ofBool zustimmungVertreter

/-- Die Tatsachen und Wertungen einer Bewerbung (§ 2 Abs 1 und 2). -/
structure Bewerbung where
  /-- Staatsangehörigkeit. -/
  staat : Staat
  /-- Verwendung nach § 4a. -/
  hoheitlich : Bool
  /-- Nachsicht des Gemeinderats von lit a (Abs 2). -/
  nachsichtStaat : Bool
  /-- Nachsicht des Gemeinderats von lit b (Abs 2). -/
  nachsichtAlter : Bool
  /-- Geburtstag. -/
  geburt : Datum
  /-- Volle Handlungsfähigkeit. -/
  handlungsfaehig : Wertung
  /-- Zustimmung des gesetzlichen Vertreters. -/
  zustimmungVertreter : Bool
  /-- Allgemeine Eignung samt besonderen Bedingungen (lit d) und deutscher Sprache (Abs 1a). -/
  eignung : Wertung
  /-- Einwandfreies Vorleben (lit e). -/
  vorleben : Wertung
  /-- Ein Ausschließungsgrund nach § 3 (siehe `ausschliessung`). -/
  ausschliessung : Wertung
  /-- Ein Aufnahmehindernis nach § 4 (siehe `aufnahmehindernis`, `gemeinderatGesperrt`). -/
  hindernis : Wertung
  /-- § 5 Abs 1 letzter Satz: Ein Dienstposten ist frei. -/
  dienstpostenFrei : Bool

/-- § 2 Abs 1 und 2, § 5 Abs 1 letzter Satz: Darf die Person am `tag` aufgenommen werden? Feststehende Mängel gehen offenen Fragen vor. `none` vor dem
14. Oktober 2020. **Lesart:** Das Alter (lit b) gilt neben der Zustimmung (lit c); siehe `darfNachGegenlesart`.

@key 20001642/p2/abs1
@key 20001642/p2/abs2 -/
def darfAufgenommenWerden (b : Bewerbung) (tag : Datum) : Option Wertung :=
  if tag.lt seit2020 then none else
  let volljaehrig := achtzehnErreicht b.geburt tag
  let alter := Wertung.ofBool (b.nachsichtAlter || volljaehrig)
  some <| Wertung.und (staatsangehoerigkeit b.staat b.hoheitlich b.nachsichtStaat) <| Wertung.und alter <|
    Wertung.und (handlungsfaehigkeit volljaehrig b.handlungsfaehig b.zustimmungVertreter) <| Wertung.und b.eignung <| Wertung.und b.vorleben <|
    Wertung.und (Wertung.nicht b.ausschliessung) <| Wertung.und (Wertung.nicht b.hindernis) (Wertung.ofBool b.dienstpostenFrei)

/-- Ausgewiesen (folgt aus der Definition): Ausländische Person mit Nachsicht in einer Verwendung nach § 4a: die
Staatsangehörigkeit bleibt offen. -/
theorem hoheitlich_trotz_nachsicht_offen (s : Staat) (h : s ≠ .oesterreich) : staatsangehoerigkeit s true true = .offen := by
  cases s <;> first | rfl | exact absurd rfl h

/-- Ausgewiesen (folgt aus der Definition): Ohne Nachsicht vom Alter wird eine Person, die das 18. Lebensjahr nicht vollendet hat, nie aufgenommen: Die Zustimmung des
gesetzlichen Vertreters allein hilft nicht. -/
theorem minderjaehrige_nur_mit_nachsicht (b : Bewerbung) (tag : Datum) (ht : tag.lt seit2020 = false)
    (hn : b.nachsichtAlter = false) (ha : achtzehnErreicht b.geburt tag = false) :
    darfAufgenommenWerden b tag = some .nein := by
  have h : ∀ x y : Wertung, Wertung.und x (Wertung.und .nein y) = .nein := by intro x y; cases x <;> cases y <;> rfl
  simp [darfAufgenommenWerden, ht, hn, ha, h, Wertung.ofBool]

/-! ## Strafregister (§ 2 Abs 1a) -/

/-- Gegenlesart zu § 2 Abs 1 lit b und c: Die Zustimmung des gesetzlichen Vertreters ersetzt bei Minderjährigen auch das
vollendete 18. Lebensjahr. Das Modell folgt ihr nicht. -/
def darfNachGegenlesart (b : Bewerbung) (tag : Datum) : Option Wertung :=
  darfAufgenommenWerden { b with nachsichtAlter := b.nachsichtAlter || b.zustimmungVertreter } tag

/-- § 2 Abs 1a: Ist die Auskunft beim Vorlegen nicht älter als ein Monat?

@key 20001642/p2/abs1a -/
def auskunftAktuell (ausgestellt vorgelegt : Datum) : Bool := vorgelegt.le (ausgestellt.plusMonate 1)

/-- Ein Nachweis aus dem Strafregister. -/
inductive Nachweis where
  /-- Strafregisterauskunft nach § 9 Strafregistergesetz 1968. -/
  | auskunft
  /-- Strafregisterbescheinigung nach § 10 Abs 1a und 1b Strafregistergesetz 1968. -/
  | bescheinigungKinder
  deriving DecidableEq, Repr

/-- § 2 Abs 1a: Welche Nachweise sind vorzulegen? `kinder`: Betreuung, Erziehung oder Unterrichtung von Kindern und
Jugendlichen.

@key 20001642/p2/abs1a -/
def nachweise (kinder : Bool) : List Nachweis := if kinder then [.auskunft, .bescheinigungKinder] else [.auskunft]

/-! ## Ausschließungsgründe (§ 3) -/

/-- § 3 Abs 1 Z 1: Art der strafgerichtlichen Verurteilung. -/
inductive Tat where
  /-- Ein Verbrechen. -/
  | verbrechen
  /-- Ein Vergehen oder eine Übertretung aus Gewinnsucht. -/
  | gewinnsucht
  /-- Ein Vergehen oder eine Übertretung gegen die öffentliche Sittlichkeit. -/
  | sittlichkeit
  /-- Ein anderes Vergehen oder eine andere Übertretung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Ausschließung. `entlassenAusOeffDienst`: auf Grund eines Strafurteils oder Disziplinarerkenntnisses aus einem öffentlichen Dienstverhältnis
entlassen; `verurteilung`: `none` ohne Verurteilung; `getilgt` nach dem Tilgungsgesetz (nicht gelesen).

@key 20001642/p3/abs1 -/
def ausschliessung (verurteilung : Option Tat) (getilgt amtsunfaehig entlassenAusOeffDienst beschraenktNichtMinderjaehrig : Bool) :
    Wertung :=
  if amtsunfaehig || entlassenAusOeffDienst || beschraenktNichtMinderjaehrig then .ja else
  match verurteilung with
  | none => .nein
  | some .sonstige => .nein
  | some _ => if getilgt then .offen else .ja

/-- Ausgewiesen (folgt aus der Definition): Eine ungetilgte Verurteilung wegen eines Verbrechens schließt in jedem Fall aus. -/
theorem verurteilung_verbrechen_schliesst_aus (a e b : Bool) : ausschliessung (some .verbrechen) false a e b = .ja := by
  cases a <;> cases e <;> cases b <;> rfl

/-- § 3 Abs 2: Ist wegen erschlichener Aufnahme zu entlassen? `dokumente`: durch Vorweis ungültiger Dokumente erschlichen;
`verschwiegen`: durch Verschweigen von Umständen erschlichen; `ausschliessend`: die verschwiegenen Umstände schließen nach Abs 1
aus.

@key 20001642/p3/abs2 -/
def entlassungsPflicht (dokumente verschwiegen : Bool) (ausschliessend : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool dokumente) (Wertung.und (Wertung.ofBool verschwiegen) ausschliessend)

/-! ## Aufnahmehindernisse (§ 4) -/

/-- § 4 Abs 1: Verhältnis zum Gemeindeorgan. Auf eingetragene Partnerschaften ist § 4 Abs 1 nach § 1b sinngemäß anzuwenden. -/
inductive Verhaeltnis where
  /-- Ehe oder eingetragene Partnerschaft. -/
  | ehe
  /-- Gerade Linie. -/
  | geradeLinie
  /-- Seitenlinie mit dem Grad. -/
  | seite (grad : Nat)
  /-- Schwägerschaft mit dem Grad. -/
  | schwaegerschaft (grad : Nat)
  /-- Durch Adoption begründete Wahlverwandtschaft. -/
  | wahlverwandt
  /-- Keines der genannten Verhältnisse. -/
  | keines
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Fällt das Verhältnis unter die Aufzählung?

@key 20001642/p4/abs1 -/
def nahe : Verhaeltnis → Bool
  | .ehe | .geradeLinie | .wahlverwandt => true
  | .seite g | .schwaegerschaft g => decide (g ≤ 3)
  | .keines => false

/-- § 4 Abs 1: Aufnahmehindernis: nahes Verhältnis und unmittelbare Über- oder Unterordnung oder Kontrolle.

@key 20001642/p4/abs1 -/
def aufnahmehindernis (v : Verhaeltnis) (ueberUnterOrdnung kontrolle : Bool) : Bool :=
  nahe v && (ueberUnterOrdnung || kontrolle)

/-- Ausgewiesen (folgt aus der Definition): Die Grenze liegt beim dritten Grad der Seitenlinie. -/
theorem dritter_grad (g : Nat) : nahe (.seite g) = true ↔ g ≤ 3 := by simp [nahe]

/-- Was nach einem später begründeten Hindernis geschieht (§ 4 Abs 2). -/
inductive Abhilfe where
  /-- Kein Hindernis. -/
  | keine
  /-- Versetzung ohne Beeinträchtigung der Dienstverwendung und des Entgelts. -/
  | versetzung
  /-- Der Bürgermeister sorgt dafür, dass die dienstlichen Belange nicht beeinträchtigt werden. -/
  | buergermeister
  deriving DecidableEq, Repr

/-- § 4 Abs 2. `versetzungMoeglich = false`: Die Versetzung ist wegen der geringen Anzahl geeigneter Dienstposten nicht möglich.

@key 20001642/p4/abs2 -/
def abhilfe (hindernis versetzungMoeglich : Bool) : Abhilfe :=
  if !hindernis then .keine else if versetzungMoeglich then .versetzung else .buergermeister

/-- § 4 Abs 3: Ist die Aufnahme einer Person gesperrt, die während ihrer Funktionsdauer dem Gemeinderat dieser Gemeinde angehört?

@key 20001642/p4/abs3 -/
def gemeinderatGesperrt (mitglied dieseGemeinde : Bool) : Bool := mitglied && dieseGemeinde

/-! ## Dienstantritt und Vordienstzeiten (§ 7) -/

/-- Verschiebung des Fristendes `tag` nach der Regel `r` und Vergleich mit dem Tag der Handlung. Vor 2000 offen. -/
def fristgerecht (r : Fristende.Regel) (k : Fristende.Fristkalender) (ende handlung : Datum) : Wertung :=
  if ende.jahr < 2000 ∨ handlung.jahr < 2000 then .offen else (r.ende k ende.toTag).rechtzeitig handlung.toTag

/-- § 7 Abs 2: Tritt der Dienstvertrag wegen Verzugs außer Kraft? `verzug`: Der Dienst wurde nicht am vereinbarten Tag
(oder in der Frist) angetreten; ohne Verzug `nein`. `vorgesehen`: der vereinbarte Tag des Dienstantritts oder der
letzte Tag der vorgesehenen Frist; `gerechtfertigt`: Tag der Rechtfertigung, `none`, wenn die Frist ohne eine abgelaufen ist.

@key 20001642/p7/abs2 -/
def vertragAusserKraft (r : Fristende.Regel) (k : Fristende.Fristkalender) (verzug : Bool) (vorgesehen : Datum)
    (gerechtfertigt : Option Datum) (ausreichend : Wertung) : Wertung :=
  if !verzug then .nein else
  match gerechtfertigt with
  | none => .ja
  | some t => Wertung.nicht (Wertung.und (fristgerecht r k (vorgesehen.plusTage 14) t) ausreichend)

/-- Ausgewiesen (folgt aus der Definition): Bei Verzug ohne Rechtfertigung tritt der Vertrag außer Kraft. -/
theorem ohne_rechtfertigung (r : Fristende.Regel) (k : Fristende.Fristkalender) (d : Datum) (a : Wertung) :
    vertragAusserKraft r k true d none a = .ja := rfl

/-- § 7 Abs 4: Zählt eine Zeit für ein von der Dienstdauer abhängiges Recht des Paragraphen `p`? Abs 4 regelt nur die Zeit **vor**
dem 18. Lebensjahr; für spätere Zeiten ist das Ergebnis `none` (andere Bestimmungen, etwa § 30a Abs 2 für den Karenzurlaub,
können sie ausnehmen).

@key 20001642/p7/abs4 -/
def zaehlt (vorAchtzehn : Bool) (p : Nat) : Option Bool :=
  if vorAchtzehn then some (p == 24 || p == 26 || p == 27 || p == 38) else none

/-- Ausgewiesen (folgt aus der Definition): Zur Zeit ab dem 18. Geburtstag sagt Abs 4 nichts. -/
theorem ab_achtzehn_ungeregelt (p : Nat) : zaehlt false p = none := rfl

/-! ## Dienstprüfung (§ 9b) -/

/-- § 9b Abs 3: Ist eine (weitere) Wiederholung am `antreten` zulässig? `bisher`: Zahl der bisherigen Wiederholungen. `none` vor dem
14. Oktober 2020 und bei einem Antreten vor dem ersten.

@key 20001642/p9b/abs3 -/
def wiederholungZulaessig (r : Fristende.Regel) (k : Fristende.Fristkalender) (erstesAntreten antreten : Datum) (bisher : Nat) :
    Option Wertung :=
  if antreten.lt seit2020 || antreten.lt erstesAntreten then none else
  some (Wertung.und (Wertung.ofBool (decide (bisher < 2))) (fristgerecht r k (erstesAntreten.plusJahre 2) antreten))

/-- Ausgewiesen (folgt aus der Definition): Nach zwei Wiederholungen ist keine weitere zulässig. -/
theorem keine_dritte_wiederholung (r : Fristende.Regel) (k : Fristende.Fristkalender) (e a : Datum) (n : Nat) (h : 2 ≤ n)
    (ha : a.lt seit2020 = false) (he : a.lt e = false) : wiederholungZulaessig r k e a n = some .nein := by
  have : ¬ n < 2 := by omega
  have hu : ∀ x : Wertung, Wertung.und .nein x = .nein := by intro x; cases x <;> rfl
  simp [wiederholungZulaessig, ha, he, this, hu, Wertung.ofBool]

/-- § 9b Abs 4: Sonderurlaub zur Vorbereitung in Stunden (einmalig). `woche`: eigene, `vollzeit`: volle Wochendienstzeit.

@key 20001642/p9b/abs4 -/
def pruefungsUrlaub (schonBeansprucht : Bool) (woche vollzeit : Nat) : Option Rat :=
  if vollzeit = 0 || vollzeit < woche then none else
  some (if schonBeansprucht then 0 else (20 : Rat) * (woche : Nat) / (vollzeit : Nat))

/-! ## Personenstand (§ 15) -/

/-- § 15: Ist die Anzeige einer Änderung des Personenstands rechtzeitig (binnen zwei Wochen)? Annahme: Die entsprechenden
Urkunden liegen bei.

@key 20001642/p15 -/
def anzeigeRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (aenderung anzeige : Datum) : Option Wertung :=
  if aenderung.lt seit2020 then none else some (fristgerecht r k (aenderung.plusTage 14) anzeige)

/-! ## Nicht-Leerheit -/

/-- Muster: volljährige österreichische Person ohne Mangel. -/
def muster : Bewerbung :=
  { staat := .oesterreich, hoheitlich := true, nachsichtStaat := false, nachsichtAlter := false, geburt := ⟨2000, 5, 1⟩,
    handlungsfaehig := .ja, zustimmungVertreter := false, eignung := .ja, vorleben := .ja, ausschliessung := .nein,
    hindernis := .nein, dienstpostenFrei := true }

/-- Mit 17 und mit Zustimmung, aber ohne Nachsicht: nach dem Modell nein, nach der Gegenlesart ja. -/
theorem minderjaehrige_lesarten_verschieden :
    darfAufgenommenWerden { muster with geburt := ⟨2010, 1, 1⟩, zustimmungVertreter := true } ⟨2027, 1, 4⟩ = some .nein ∧
    darfNachGegenlesart { muster with geburt := ⟨2010, 1, 1⟩, zustimmungVertreter := true } ⟨2027, 1, 4⟩ = some .ja := by decide

example : darfAufgenommenWerden muster ⟨2027, 1, 4⟩ = some .ja := by decide
example : darfAufgenommenWerden { muster with dienstpostenFrei := false } ⟨2027, 1, 4⟩ = some .nein := by decide
example : darfAufgenommenWerden muster ⟨2020, 10, 13⟩ = none := by decide
example : darfAufgenommenWerden muster ⟨2020, 10, 14⟩ = some .ja := by decide
example : darfAufgenommenWerden { muster with eignung := .offen } ⟨2027, 1, 4⟩ = some .offen := by decide
example : darfAufgenommenWerden { muster with eignung := .offen, hindernis := .ja } ⟨2027, 1, 4⟩ = some .nein := by decide
example : darfAufgenommenWerden { muster with geburt := ⟨2009, 1, 5⟩ } ⟨2027, 1, 4⟩ = some .nein := by decide
example : darfAufgenommenWerden { muster with geburt := ⟨2009, 1, 4⟩ } ⟨2027, 1, 4⟩ = some .ja := by decide
example : darfAufgenommenWerden
    { muster with geburt := ⟨2010, 1, 1⟩, nachsichtAlter := true, zustimmungVertreter := true } ⟨2027, 1, 4⟩ = some .ja := by
  decide
example : darfAufgenommenWerden
    { muster with geburt := ⟨2010, 1, 1⟩, nachsichtAlter := true, zustimmungVertreter := false } ⟨2027, 1, 4⟩ = some .nein := by
  decide
example : staatsangehoerigkeit .gleichgestellt false false = .ja := by decide
example : staatsangehoerigkeit .sonstige false false = .nein := by decide
example : staatsangehoerigkeit .sonstige false true = .ja := by decide
example : staatsangehoerigkeit .gleichgestellt true false = .nein := by decide
example : staatsangehoerigkeit .sonstige true true = .offen := hoheitlich_trotz_nachsicht_offen .sonstige (by decide)
example : darfAufgenommenWerden { muster with geburt := ⟨2010, 1, 1⟩, zustimmungVertreter := true } ⟨2027, 1, 4⟩
    = some .nein := minderjaehrige_nur_mit_nachsicht _ _ (by decide) rfl (by decide)
example : achtzehnErreicht ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = true := by decide
example : achtzehnErreicht ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = false := by decide
example : achtzehnErreicht ⟨2009, 1, 1⟩ ⟨2027, 1, 1⟩ = true ∧ achtzehnErreicht ⟨2009, 1, 2⟩ ⟨2027, 1, 1⟩ = false := by decide
example : auskunftAktuell ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = true := by decide
example : auskunftAktuell ⟨2027, 3, 10⟩ ⟨2027, 4, 11⟩ = false := by decide
example : nachweise true = [.auskunft, .bescheinigungKinder] ∧ nachweise false = [.auskunft] := by decide
example : ausschliessung (some .verbrechen) false false false false = .ja :=
  verurteilung_verbrechen_schliesst_aus false false false
example : ausschliessung (some .gewinnsucht) true false false false = .offen := by decide
example : ausschliessung (some .sittlichkeit) false false false false = .ja := by decide
example : ausschliessung (some .sonstige) false false false false = .nein := by decide
example : ausschliessung none false false true false = .ja := by decide
example : entlassungsPflicht true false .nein = .ja ∧ entlassungsPflicht false true .ja = .ja ∧
    entlassungsPflicht false true .nein = .nein ∧ entlassungsPflicht false true .offen = .offen ∧
    entlassungsPflicht false false .ja = .nein := by decide
example : aufnahmehindernis (.seite 3) true false = true := by decide
example : aufnahmehindernis (.seite 4) true true = false := by decide
example : aufnahmehindernis (.schwaegerschaft 2) false true = true := by decide
example : aufnahmehindernis .ehe false false = false := by decide
example : nahe (.seite 3) = true := (dritter_grad 3).2 (by decide)
example : abhilfe true false = .buergermeister ∧ abhilfe true true = .versetzung ∧ abhilfe false true = .keine := by decide
example : gemeinderatGesperrt true true = true ∧ gemeinderatGesperrt true false = false := by decide
-- Dienstantritt am Montag, 1. März 2027; die zwei Wochen enden Montag, 15. März.
example : vertragAusserKraft .art5 (Fristende.argKalender) true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) .ja = .nein := by decide +kernel
example : vertragAusserKraft .art5 (Fristende.argKalender) true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) .ja = .ja := by decide +kernel
-- Ende am Sonntag, 14. März 2027: nach Art 5 EuFrÜb erst Montag.
example : vertragAusserKraft .art5 (Fristende.argKalender) true ⟨2027, 2, 28⟩ (some ⟨2027, 3, 15⟩) .ja = .nein := by decide +kernel
example : vertragAusserKraft .keine (Fristende.argKalender) true ⟨2027, 2, 28⟩ (some ⟨2027, 3, 15⟩) .ja = .ja := by decide +kernel
example : vertragAusserKraft .art5 (Fristende.argKalender) false ⟨2027, 3, 1⟩ none .ja = .nein := by decide
example : vertragAusserKraft .art5 (Fristende.argKalender) true ⟨2027, 3, 1⟩ none .ja = .ja :=
  ohne_rechtfertigung .art5 _ _ .ja
example : zaehlt true 26 = some true ∧ zaehlt true 18 = some false := by decide
example : zaehlt false 18 = none := ab_achtzehn_ungeregelt 18
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2025, 3, 2⟩ 0 = none := by decide +kernel
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ 1 = some .ja := by decide +kernel
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ 1 = some .nein := by decide +kernel
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ 2 = some .nein :=
  keine_dritte_wiederholung _ _ _ _ 2 (by decide) (by decide) (by decide)
example : pruefungsUrlaub false 20 40 = some 10 := by decide +kernel
example : pruefungsUrlaub false 40 40 = some 20 ∧ pruefungsUrlaub true 40 40 = some 0 ∧
    pruefungsUrlaub false 41 40 = none := by decide +kernel
example : anzeigeRechtzeitig .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.StmkGVBG.Aufnahme
