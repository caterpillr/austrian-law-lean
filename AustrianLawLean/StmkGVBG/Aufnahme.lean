import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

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
der Minderjährigkeit“. Abs 2: Wer die Aufnahme durch ungültige Dokumente oder Verschweigen erschlichen hat, „ist er zu
entlassen“, wenn die Umstände nach Abs 1 ausschließen.

**§ 4 GVBG (LST40027479).** Abs 1: Ehegatte, Verwandte in gerader Linie, „Seitenverwandte und Verschwägerte bis zum dritten
Grad“ und Wahlverwandte eines Gemeindeorgans dürfen nicht aufgenommen werden, wenn sie diesem „dienstlich unmittelbar über- oder
untergeordnet“ oder seiner unmittelbaren Kontrolle unterstellt wären. Abs 2: Entsteht das Hindernis später, ist durch Versetzung
abzuhelfen; sonst hat der Bürgermeister dafür zu sorgen, dass die dienstlichen Belange nicht beeinträchtigt werden. Abs 3: „Ein
Mitglied des Gemeinderates kann während seiner Funktionsdauer in der betreffenden Gemeinde nicht als Vertragsbediensteter
aufgenommen werden.“ **§ 4a GVBG (LST40027480):** hoheitliche Verwendungen „sind österreichischen Staatsbürgern zuzuweisen.“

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

§§ 2, 7 Abs 5 und 9b stehen in der seit dem 14. Oktober 2020 geltenden Fassung (§ 43 Abs 17, LGBl. Nr. 90/2020). Die
Prüfungen dieses Moduls rechnen einheitlich ab diesem Tag und geben davor `none`, auch für §§ 3, 4, 4a, 7 Abs 2 und 4 und 15,
für die § 43 keine spätere Änderung nennt oder ein früheres Datum (§ 4a: 1. Jänner 1994, § 43 Abs 10; § 15: 25. September 2010,
§ 43 Abs 14). Frühere Fassungen sind nicht gelesen.

## Lesarten

* **Nachsicht und § 4a:** § 2 Abs 2 erlaubt Nachsicht von lit a, § 4a sagt „ausschließlich“ Österreichern zuzuweisen. Ob die
  Nachsicht bei einer hoheitlichen Verwendung wirkt, ist offen.
* **Geburtstag am 29. Februar:** Ob das 18. Lebensjahr in einem Gemeinjahr am 28. Februar oder am 1. März vollendet ist, ist
  am 28. Februar offen.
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

* **Minderjährige (`minderjaehrige_nur_mit_nachsicht`):** Die Klausel über die Zustimmung des gesetzlichen Vertreters wirkt nur,
  wenn der Gemeinderat vom Mindestalter Nachsicht erteilt hat, weil lit b das vollendete 18. Lebensjahr verlangt.
* **Ausländische Staatsangehörige mit Nachsicht (`hoheitlich_trotz_nachsicht_offen`):** Für hoheitliche Verwendungen lässt das
  Modell die Nachsicht offen.

## Nicht modelliert

* § 2a (Anerkennung von Berufsqualifikationen, Verweis auf das StGAB), § 5 (Aufnahme: Dienstposten, Entlohnungsstufe,
  Ermessen), § 6 (Übernahme innerhalb der Gemeinde).
* Ob Eignung, Vorleben und Deutschkenntnisse vorliegen (Wertungen); welche „besonderen Vorschriften“ Bedingungen festsetzen.
* § 7 Abs 1, 3 und 5 (Vorrückungsstichtag nach dem Recht der Landesvertragsbediensteten); ob § 7 Abs 4 dem Unionsrecht
  entspricht, ist nicht geprüft.
* § 9b Abs 1 und 2 (Inhalt der Prüfung, Ersetzung durch vergleichbare Prüfungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4a, 7, 9b, 15 GVBG (Steiermark) | `minderjaehrige_nur_mit_nachsicht`, `hoheitlich_trotz_nachsicht_offen`, `verurteilung_verbrechen_schliesst_aus`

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

@key 20001642/p2/abs1/lit_a
@key 20001642/p4a -/
def staatsangehoerigkeit (s : Staat) (hoheitlich nachsicht : Bool) : Wertung :=
  match s, hoheitlich, nachsicht with
  | .oesterreich, _, _ => .ja
  | _, true, true => .offen
  | _, true, false => .nein
  | .gleichgestellt, false, _ => .ja
  | .sonstige, false, true => .ja
  | .sonstige, false, false => .nein

/-- § 2 Abs 1 lit b: Ist das 18. Lebensjahr am `tag` vollendet? Am 28. Februar eines Gemeinjahres nach einem Geburtstag am
29. Februar offen.

@key 20001642/p2/abs1/lit_b -/
def achtzehnVollendet (geburt tag : Datum) : Wertung :=
  let g := geburt.plusJahre 18
  if geburt.monat = 2 ∧ geburt.tag = 29 ∧ g.tag = 28 ∧ tag = g then .offen
  else Wertung.ofBool (g.le tag)

/-- § 2 Abs 1 lit c: volle Handlungsfähigkeit; bei Minderjährigen die Zustimmung des gesetzlichen Vertreters.

@key 20001642/p2/abs1/lit_c -/
def handlungsfaehigkeit (volljaehrig : Wertung) (voll : Wertung) (zustimmungVertreter : Bool) : Wertung :=
  match volljaehrig with
  | .ja => voll
  | .nein => Wertung.ofBool zustimmungVertreter
  | .offen => if zustimmungVertreter then (if voll = .ja then .ja else .offen) else (if voll = .nein then .nein else .offen)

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

/-- § 2 Abs 1 und 2: Darf die Person am `tag` aufgenommen werden? Feststehende Mängel gehen offenen Fragen vor. `none` vor dem
14. Oktober 2020.

@key 20001642/p2/abs1
@key 20001642/p2/abs2 -/
def darfAufgenommenWerden (b : Bewerbung) (tag : Datum) : Option Wertung :=
  if tag.lt seit2020 then none else
  let volljaehrig := achtzehnVollendet b.geburt tag
  let alter := if b.nachsichtAlter then Wertung.ja else volljaehrig
  some <| Wertung.und (staatsangehoerigkeit b.staat b.hoheitlich b.nachsichtStaat) <| Wertung.und alter <|
    Wertung.und (handlungsfaehigkeit volljaehrig b.handlungsfaehig b.zustimmungVertreter) <| Wertung.und b.eignung <| Wertung.und b.vorleben <|
    Wertung.und (Wertung.nicht b.ausschliessung) (Wertung.nicht b.hindernis)

/-- Ausländische Person mit Nachsicht in einer Verwendung nach § 4a: die Staatsangehörigkeit bleibt offen. -/
theorem hoheitlich_trotz_nachsicht_offen (s : Staat) (h : s ≠ .oesterreich) : staatsangehoerigkeit s true true = .offen := by
  cases s <;> first | rfl | exact absurd rfl h

/-- Ohne Nachsicht vom Alter wird eine Person, die das 18. Lebensjahr nicht vollendet hat, nie aufgenommen: Die Zustimmung des
gesetzlichen Vertreters allein hilft nicht. -/
theorem minderjaehrige_nur_mit_nachsicht (b : Bewerbung) (tag : Datum) (ht : tag.lt seit2020 = false)
    (hn : b.nachsichtAlter = false) (ha : achtzehnVollendet b.geburt tag = .nein) :
    darfAufgenommenWerden b tag = some .nein := by
  have h : ∀ x y : Wertung, Wertung.und x (Wertung.und .nein y) = .nein := by intro x y; cases x <;> cases y <;> rfl
  simp [darfAufgenommenWerden, ht, hn, ha, h]

/-! ## Strafregister (§ 2 Abs 1a) -/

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

/-- § 3 Abs 1: Ausschließung. `verurteilung`: `none` ohne Verurteilung; `getilgt` nach dem Tilgungsgesetz (nicht gelesen).

@key 20001642/p3/abs1 -/
def ausschliessung (verurteilung : Option Tat) (getilgt amtsunfaehig entlassenAusOeffDienst beschraenktNichtMinderjaehrig : Bool) :
    Wertung :=
  if amtsunfaehig || entlassenAusOeffDienst || beschraenktNichtMinderjaehrig then .ja else
  match verurteilung with
  | none => .nein
  | some .sonstige => .nein
  | some _ => if getilgt then .offen else .ja

/-- Eine ungetilgte Verurteilung wegen eines Verbrechens schließt in jedem Fall aus. -/
theorem verurteilung_verbrechen_schliesst_aus (a e b : Bool) : ausschliessung (some .verbrechen) false a e b = .ja := by
  cases a <;> cases e <;> cases b <;> rfl

/-- § 3 Abs 2: Ist wegen erschlichener Aufnahme zu entlassen? `ausschliessend`: Die verschwiegenen Umstände schließen nach Abs 1
aus.

@key 20001642/p3/abs2 -/
def entlassungsPflicht (erschlichen : Bool) (ausschliessend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool erschlichen) ausschliessend

/-! ## Aufnahmehindernisse (§ 4) -/

/-- § 4 Abs 1: Verhältnis zum Gemeindeorgan. Die eingetragene Partnerschaft steht nach § 1b der Ehe gleich. -/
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

/-- Die Grenze liegt beim dritten Grad der Seitenlinie. -/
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

/-- § 4 Abs 2.

@key 20001642/p4/abs2 -/
def abhilfe (hindernis versetzungMoeglich : Bool) : Abhilfe :=
  if !hindernis then .keine else if versetzungMoeglich then .versetzung else .buergermeister

/-- § 4 Abs 3: Ist die Aufnahme einer Person gesperrt, die während ihrer Funktionsdauer dem Gemeinderat dieser Gemeinde angehört?

@key 20001642/p4/abs3 -/
def gemeinderatGesperrt (mitglied dieseGemeinde : Bool) : Bool := mitglied && dieseGemeinde

/-! ## Dienstantritt und Vordienstzeiten (§ 7) -/

/-- Verschiebung des Fristendes `tag` nach der Regel `r` und Vergleich mit dem Tag der Handlung. -/
def fristgerecht (r : Fristende.Regel) (k : Fristende.Fristkalender) (ende handlung : Datum) : Wertung :=
  (r.ende k ende.toTag).rechtzeitig handlung.toTag

/-- § 7 Abs 2: Tritt der Dienstvertrag wegen Verzugs außer Kraft? `vorgesehen`: der vereinbarte Tag des Dienstantritts oder der
letzte Tag der vorgesehenen Frist; `gerechtfertigt`: Tag der Rechtfertigung, `none` ohne eine.

@key 20001642/p7/abs2 -/
def vertragAusserKraft (r : Fristende.Regel) (k : Fristende.Fristkalender) (vorgesehen : Datum) (gerechtfertigt : Option Datum)
    (ausreichend : Wertung) : Wertung :=
  match gerechtfertigt with
  | none => .ja
  | some t => Wertung.nicht (Wertung.und (fristgerecht r k (vorgesehen.plusTage 14) t) ausreichend)

/-- Ohne Rechtfertigung tritt der Vertrag in jedem Fall außer Kraft. -/
theorem ohne_rechtfertigung (r : Fristende.Regel) (k : Fristende.Fristkalender) (d : Datum) (a : Wertung) :
    vertragAusserKraft r k d none a = .ja := rfl

/-- § 7 Abs 4: Zählt eine Zeit für ein von der Dienstdauer abhängiges Recht des Paragraphen `p`?

@key 20001642/p7/abs4 -/
def zaehlt (vorAchtzehn : Bool) (p : Nat) : Bool := !vorAchtzehn || p == 24 || p == 26 || p == 27 || p == 38

/-- Zeit ab dem 18. Geburtstag zählt für jeden Paragraphen. -/
theorem ab_achtzehn_zaehlt (p : Nat) : zaehlt false p = true := by simp [zaehlt]

/-! ## Dienstprüfung (§ 9b) -/

/-- § 9b Abs 3: Ist eine (weitere) Wiederholung am `antreten` zulässig? `bisher`: Zahl der bisherigen Wiederholungen.

@key 20001642/p9b/abs3 -/
def wiederholungZulaessig (r : Fristende.Regel) (k : Fristende.Fristkalender) (erstesAntreten antreten : Datum) (bisher : Nat) :
    Option Wertung :=
  if antreten.lt seit2020 then none else
  some (Wertung.und (Wertung.ofBool (decide (bisher < 2))) (fristgerecht r k (erstesAntreten.plusJahre 2) antreten))

/-- Nach zwei Wiederholungen ist keine weitere zulässig. -/
theorem keine_dritte_wiederholung (r : Fristende.Regel) (k : Fristende.Fristkalender) (e a : Datum) (n : Nat) (h : 2 ≤ n)
    (ha : a.lt seit2020 = false) : wiederholungZulaessig r k e a n = some .nein := by
  have : ¬ n < 2 := by omega
  have hu : ∀ x : Wertung, Wertung.und .nein x = .nein := by intro x; cases x <;> rfl
  simp [wiederholungZulaessig, ha, this, hu, Wertung.ofBool]

/-- § 9b Abs 4: Sonderurlaub zur Vorbereitung in Stunden (einmalig). `woche`: eigene, `vollzeit`: volle Wochendienstzeit.

@key 20001642/p9b/abs4 -/
def pruefungsUrlaub (schonBeansprucht : Bool) (woche vollzeit : Nat) : Rat :=
  if schonBeansprucht || vollzeit = 0 then 0 else (20 : Rat) * (min woche vollzeit : Nat) / (vollzeit : Nat)

/-! ## Personenstand (§ 15) -/

/-- § 15: Ist die Anzeige einer Änderung des Personenstands rechtzeitig (binnen zwei Wochen)?

@key 20001642/p15 -/
def anzeigeRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (aenderung anzeige : Datum) : Option Wertung :=
  if aenderung.lt seit2020 then none else some (fristgerecht r k (aenderung.plusTage 14) anzeige)

/-! ## Nicht-Leerheit -/

/-- Muster: volljährige österreichische Person ohne Mangel. -/
def muster : Bewerbung :=
  { staat := .oesterreich, hoheitlich := true, nachsichtStaat := false, nachsichtAlter := false, geburt := ⟨2000, 5, 1⟩,
    handlungsfaehig := .ja, zustimmungVertreter := false, eignung := .ja, vorleben := .ja, ausschliessung := .nein,
    hindernis := .nein }

example : darfAufgenommenWerden muster ⟨2027, 1, 4⟩ = some .ja := by decide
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
example : achtzehnVollendet ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = .offen := by decide
example : achtzehnVollendet ⟨2008, 2, 29⟩ ⟨2026, 3, 1⟩ = .ja := by decide
example : achtzehnVollendet ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = .nein := by decide
example : auskunftAktuell ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = true := by decide
example : auskunftAktuell ⟨2027, 3, 10⟩ ⟨2027, 4, 11⟩ = false := by decide
example : nachweise true = [.auskunft, .bescheinigungKinder] ∧ nachweise false = [.auskunft] := by decide
example : ausschliessung (some .verbrechen) false false false false = .ja :=
  verurteilung_verbrechen_schliesst_aus false false false
example : ausschliessung (some .gewinnsucht) true false false false = .offen := by decide
example : ausschliessung (some .sittlichkeit) false false false false = .ja := by decide
example : ausschliessung (some .sonstige) false false false false = .nein := by decide
example : ausschliessung none false false true false = .ja := by decide
example : entlassungsPflicht true .ja = .ja ∧ entlassungsPflicht false .ja = .nein ∧ entlassungsPflicht true .offen = .offen := by
  decide
example : aufnahmehindernis (.seite 3) true false = true := by decide
example : aufnahmehindernis (.seite 4) true true = false := by decide
example : aufnahmehindernis (.schwaegerschaft 2) false true = true := by decide
example : aufnahmehindernis .ehe false false = false := by decide
example : nahe (.seite 3) = true := (dritter_grad 3).2 (by decide)
example : abhilfe true false = .buergermeister ∧ abhilfe true true = .versetzung ∧ abhilfe false true = .keine := by decide
example : gemeinderatGesperrt true true = true ∧ gemeinderatGesperrt true false = false := by decide
-- Dienstantritt am Montag, 1. März 2027; die zwei Wochen enden Montag, 15. März.
example : vertragAusserKraft .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) .ja = .nein := by decide +kernel
example : vertragAusserKraft .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) .ja = .ja := by decide +kernel
-- Ende am Sonntag, 14. März 2027: nach Art 5 EuFrÜb erst Montag.
example : vertragAusserKraft .art5 (Fristende.argKalender) ⟨2027, 2, 28⟩ (some ⟨2027, 3, 15⟩) .ja = .nein := by decide +kernel
example : vertragAusserKraft .keine (Fristende.argKalender) ⟨2027, 2, 28⟩ (some ⟨2027, 3, 15⟩) .ja = .ja := by decide +kernel
example : vertragAusserKraft .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ none .ja = .ja :=
  ohne_rechtfertigung .art5 _ _ .ja
example : zaehlt true 26 = true ∧ zaehlt true 18 = false := by decide
example : zaehlt false 18 = true := ab_achtzehn_zaehlt 18
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ 1 = some .ja := by decide +kernel
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ 1 = some .nein := by decide +kernel
example : wiederholungZulaessig .keine (Fristende.argKalender) ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ 2 = some .nein :=
  keine_dritte_wiederholung _ _ _ _ 2 (by decide) (by decide)
example : pruefungsUrlaub false 20 40 = 10 := by decide +kernel
example : pruefungsUrlaub false 40 40 = 20 ∧ pruefungsUrlaub true 40 40 = 0 := by decide +kernel
example : anzeigeRechtzeitig .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig .art5 (Fristende.argKalender) ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.StmkGVBG.Aufnahme
