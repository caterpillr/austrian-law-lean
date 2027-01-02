import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Buchführungs- und Gebarungsverordnung für atypische Gemeindegutsagrargemeinschaften: Zahlungen (§§ 6 bis 8)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Buchführungs- und Gebarungsverordnung für atypische Gemeindegutsagrargemeinschaften (Tirol, Gesetzesnummer `20000564`),
Gesamtfassung abgerufen am 2. Jänner 2027 (Zwischenspeicher `.ris-cache/GF_LrT_20000564_2027-01-02.html`).
Fassung: § 6 (`LTI40036695`, seit 15. Juli 2014), § 7 (`LTI40039284`, seit 1. Jänner 2017; die Fassung vom 15. Juli 2014 bis
31. Dezember 2016 ist nicht gelesen), § 8 (`LTI40036697`, seit 15. Juli 2014).

Wortlaut (Auszug):

* § 7 Abs 1: „Zur Zahlung freigegeben“, „Zur Vereinnahmung freigegeben“ oder „Zur Verrechnung freigegeben“ auf der Verrechnungsunterlage.
* § 7 Abs 3: „Auszahlungsanordnungen zu Lasten des laufenden Haushaltsjahres dürfen nur vorgenommen werden, wenn die haushaltsrechtlichen
  Voraussetzungen vorliegen.“
* § 8 Abs 2: Die Ermächtigung zur Abbuchung „darf nur dann erteilt werden, wenn“ drei Bedingungen erfüllt sind (lit a bis c).
* § 8 Abs 5: „Barauszahlungen dürfen nur gegen eine Auszahlungsbestätigung getätigt werden.“ Die Bestätigung nennt Name, Betrag,
  Zahlungsgrund, Ort und Tag und die eigenhändige Unterschrift des Empfängers.
* § 8 Abs 6: „Betrag erhalten“ mit Angabe des Ortes und des Tages der Zahlung sowie der eigenhändigen Unterschrift des Empfängers.

## Geltungsbeginn

Die Verordnung gilt in dieser Gesamtfassung seit 15. Juli 2014 (RIS). Die Funktionen mit einem Stichtag sagen `offen` für jeden Tag vor dem
1. Jänner 2017, weil die Fassung von § 7 (und § 9) davor nicht gelesen ist (`formAm`).

## Lesarten und Annahmen

* **Zweite Bestätigung.** § 7 Abs 2 verlangt die zweite Person in beiden Angelegenheiten des § 6 Abs 1 (lit a: Stellvertreter des
  Substanzverwalters; lit b: weiteres Ausschussmitglied bzw. weiteres Mitglied der Agrargemeinschaft ohne Ausschuss). Welche Person es
  ist, ist eine Eingabe; das Modell prüft nur, dass eine zweite Bestätigung vorliegt.
* **Sachliche und rechnerische Richtigkeit** (Grund und Höhe der Zahlung) prüft das Modell nicht. Es nimmt die Bestätigung als Tatsache.
* **Notwendige Bedingungen.** Die Vorschriften mit „nur dann, wenn“ und „nur gegen“ nennen notwendige Bedingungen: Fehlt eine, ist das
  Ergebnis `nein`; sind alle da, sagt die Vorschrift nicht mehr als „nicht ausgeschlossen“, also `offen`.
* **Nachweis der Barauszahlung.** § 8 Abs 5 und 6 sind zwei Wege; das Modell kennt beide (`Nachweis`).

## Befunde

* Eine Zahlungsanordnung ohne zweite Bestätigung ist nicht formgerecht (`formGemaess`), auch wenn die Klausel und die erste Unterschrift da sind.
* Eine Barauszahlung ohne vollständigen Nachweis ist `nein`; das Modell sagt dort nie `ja` (`tir_barauszahlung_nie_ja`).
* Die Lastschrifterlaubnis ist nur dann `nein`, wenn eine der Bedingungen des § 8 Abs 2 `nein` ist (lit c zählt beim
  Dauerauftrag nicht); alle erfüllt heißt nur `offen`.

## Rechtsprechung

Abfragen im RIS ergaben keinen Rechtssatz: Vwgh nach dem Titel der Verordnung, Lvwg nach Stichwörtern zu Gemeindegut und Buchführung
(Abfrage vom 2. Jänner 2027). Eine Abfrage beim Vfgh ist nicht gemacht. Der Wortlaut gilt ohne Auslegung durch Gerichte, soweit die
Abfragen reichen.

## Nicht modelliert

* Auf dem Stempel ist Nichtzutreffendes zu streichen (§ 7 Abs 1), und die Bestätigung steht auf der zugrunde liegenden
  Verrechnungsunterlage (§ 6 Abs 2): beides ist keine eigene Eingabe; `klausel` und `zweitePersonBestaetigt` setzen es voraus.
* Die Verordnung ‚Gebarungsprüfung, Kostenersatz für die Durchführung‘ (Gesetzesnummer 20000574) ist nicht gelesen.

* @nicht-modelliert 20000564/p6/abs1: Zuständigkeit für die Prüfung von Grund und Höhe; die Zuständigkeit ist die Eingabe, nicht gebaut.
* @nicht-modelliert 20000564/p8/abs1: Bargeldloser Zahlungsverkehr „nach Möglichkeit“, ohne Rechtsfolge.
* @nicht-modelliert 20000564/p8/abs3: Niedrige Kassenbestände als Sollvorschrift, keine Zahl.
* Die Form der Quittungen (Durchschreibeverfahren, zwei Ausfertigungen, § 8 Abs 4) ist nicht gebaut; Inhalt und Pflicht der Angaben sind es.
* Die Haushaltsvoraussetzungen des § 7 Abs 3 (Voranschlag, Haushaltsrecht) sind eine Eingabe.
* § 7 Abs 4 Sammelanordnungen: Gleichartigkeit ist eine Eingabe, kein Begriff der Verordnung.
-/

-- Modultabelle: §§ 6 Abs 2, 7 und 8 Tiroler Buchführungs- und Gebarungsverordnung (Gemeindegut) | `tir_formGemaess_ja_nur_mit_allen`, `tir_barauszahlung_nie_ja`

namespace AustrianLawLean.TirBGV.Zahlungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag der Fassung von § 7 und § 9 (1. Jänner 2017). -/
def geltungsbeginnNeu : Datum := ⟨2017, 1, 1⟩

/-- Eine Zahlungsanordnung mit allen Tatsachen, nach denen § 6 Abs 2 und § 7 Abs 1, 2 und 4 fragen. Jedes Feld ist Eingabe;
    es gibt keine Voreinstellung. -/
structure Anordnung where
  /-- § 7 Abs 1: Klausel „Zur Zahlung freigegeben“ (oder „Zur Vereinnahmung …“, „Zur Verrechnung …“) auf der Verrechnungsunterlage. -/
  klausel : Bool
  /-- § 7 Abs 2: eigenhändige Unterschrift des Anordnungsbefugten (Substanzverwalter bzw. Obmann). -/
  befugterUnterschrieben : Bool
  /-- § 7 Abs 2 lit a und b: Bestätigung durch die zweite Person (Stellvertreter, weiteres Ausschussmitglied bzw. weiteres Mitglied). -/
  zweitePersonBestaetigt : Bool
  /-- § 7 Abs 2 Schlussteil: mit vollem Namenszug und unter Beisetzung des Datums. -/
  namenszugUndDatum : Bool
  /-- § 6 Abs 2 Satz 2: die Bestätigung erfolgt vor der Erteilung der Zahlungsanordnung. -/
  bestaetigungVorAnordnung : Bool
  /-- § 7 Abs 4: die Anordnung fasst mehrere Zahlungen zusammen (Sammelanordnung). -/
  sammel : Bool
  /-- § 7 Abs 4: die Zahlungen einer Sammelanordnung sind gleichartig. -/
  gleichartig : Bool

/-- § 6 Abs 2 und § 7 Abs 1, 2 und 4: Ist die Form der Zahlungsanordnung gewahrt? `ja`, wenn alle geforderten Merkmale vorliegen;
    sonst `nein`. Grund und Höhe der Zahlung sind damit nicht geprüft.
    @key p6/abs2
    @key p7/abs1
    @key p7/abs2
    @key p7/abs4
    -/
def formGemaess (a : Anordnung) : Wertung :=
  if a.klausel && a.befugterUnterschrieben && a.zweitePersonBestaetigt && a.namenszugUndDatum
      && a.bestaetigungVorAnordnung && (!a.sammel || a.gleichartig) then .ja else .nein

/-- `formGemaess` mit dem Stichtag der Anordnung: vor dem 1. Jänner 2017 gilt der nicht gelesene ältere Wortlaut von § 7, also `offen`. -/
def formAm (tag : Datum) (a : Anordnung) : Wertung :=
  if Datum.lt tag geltungsbeginnNeu then .offen else formGemaess a

/-- § 7 Abs 3: Eine Auszahlungsanordnung zu Lasten des laufenden Haushaltsjahres darf nur erfolgen, wenn die haushaltsrechtlichen
    Voraussetzungen vorliegen. Fehlen sie, `nein`; liegen sie vor, ist die Vorschrift nicht im Weg (`offen`).
    @key p7/abs3
    -/
def haushaltszulaessig (laufendesJahr haushaltsrechtlichErfuellt : Bool) : Wertung :=
  if laufendesJahr && !haushaltsrechtlichErfuellt then .nein else .offen

/-- § 8 Abs 2: Die Ermächtigung zur Abbuchung „darf nur dann erteilt werden, wenn“ lit a (zu erwartende ordnungsgemäße Abrechnung) und
    lit b (Forderung zeitlich und der Höhe nach abschätzbar) vorliegen. lit c (Gutschrift bei Widerspruch) nennt nur das
    Lastschrifteinzugsverfahren; beim Dauerauftrag ist lit c nach dem Wortlaut nicht Bedingung (`lastschrift` ist die Verfahrensart, Eingabe).
    Eine nicht erfüllte Bedingung ist `nein`; alle erfüllt heißt nur `offen`, weil die Erteilung selbst nicht geregelt ist.
    @key p8/abs2
    -/
def lastschriftErmaechtigung (lastschrift : Bool) (a b c : Wertung) : Wertung :=
  match (if lastschrift then Wertung.und (Wertung.und a b) c else Wertung.und a b) with
  | .nein => .nein
  | _ => .offen

/-- Angaben einer Einzahlungs- oder Auszahlungsbestätigung (§ 8 Abs 4: Name des Einzahlers, Betrag, Zahlungsgrund, Ort und Tag,
    eigenhändige Unterschrift des Ausstellers; § 8 Abs 5: dieselben Angaben mit der Unterschrift des Empfängers). -/
structure Beleg where
  /-- Name des Einzahlers bzw. Empfängers. -/
  name : Bool
  /-- Betrag. -/
  betrag : Bool
  /-- Zahlungsgrund. -/
  zahlungsgrund : Bool
  /-- Ort und Tag der Zahlung. -/
  ortUndTag : Bool
  /-- eigenhändige Unterschrift. -/
  unterschrift : Bool

/-- Der Beleg enthält alle fünf Angaben, die § 8 Abs 4 für die Einzahlungsbestätigung und § 8 Abs 5 für die Auszahlungsbestätigung verlangt.
    @key p8/abs4
    @key p8/abs5
    -/
def Beleg.vollstaendig (b : Beleg) : Bool :=
  b.name && b.betrag && b.zahlungsgrund && b.ortUndTag && b.unterschrift

/-- Wie eine Barauszahlung nachgewiesen wird: § 8 Abs 5 (eine vollständige Auszahlungsbestätigung), § 8 Abs 6 (der Vermerk „Betrag erhalten“
    mit Ort, Tag und Unterschrift auf der Zahlungsanordnung oder der Originalrechnung) oder kein Nachweis. -/
inductive Nachweis where
  | bestaetigung (b : Beleg)
  | vermerk (betragErhalten ortUndTag unterschrift : Bool)
  | keiner

/-- Der Nachweis trägt alles, was § 8 Abs 5 bzw. Abs 6 verlangt. -/
def Nachweis.gueltig : Nachweis → Bool
  | .bestaetigung b => b.vollstaendig
  | .vermerk e o u => e && o && u
  | .keiner => false

/-- § 8 Abs 5: Barauszahlungen dürfen nur gegen eine Auszahlungsbestätigung getätigt werden. Fehlt der Nachweis, `nein`;
    liegt er vollständig vor, schließt die Vorschrift die Barauszahlung nicht aus (`offen`).
    @key p8/abs5
    @key p8/abs6
    -/
def barauszahlungNichtAusgeschlossen (n : Nachweis) : Wertung :=
  if n.gueltig then .offen else .nein

/-! ## Sätze -/

/-- Ein Beispiel für einen Obmann, der allein zeichnet: zweite Bestätigung fehlt. Voreinstellung nur für Beispiele. -/
def musterNurEineUnterschrift : Anordnung :=
  { klausel := true, befugterUnterschrieben := true, zweitePersonBestaetigt := false, namenszugUndDatum := true,
    bestaetigungVorAnordnung := true, sammel := false, gleichartig := false }

/-- Ein vollständig gewahrter Fall einer Einzelanordnung. -/
def musterVollstaendig : Anordnung :=
  { klausel := true, befugterUnterschrieben := true, zweitePersonBestaetigt := true, namenszugUndDatum := true,
    bestaetigungVorAnordnung := true, sammel := false, gleichartig := false }

/-- Eine Zahlungsanordnung mit nur einer Unterschrift reicht nicht: Fehlt die zweite Bestätigung, ist die Form `nein`. -/
example : formGemaess musterNurEineUnterschrift = .nein := by decide

/-- Ist alles da, ist die Form gewahrt. -/
example : formGemaess musterVollstaendig = .ja := by decide

/-- Eine Sammelanordnung mit ungleichartigen Zahlungen ist `nein`, eine mit gleichartigen nicht. -/
example : formGemaess { musterVollstaendig with sammel := true, gleichartig := false } = .nein ∧
    formGemaess { musterVollstaendig with sammel := true, gleichartig := true } = .ja := by decide

/-- Vor dem 1. Jänner 2017 gibt die Funktion `offen`, am 1. Jänner 2017 entscheidet sie. -/
example : formAm ⟨2016, 12, 31⟩ musterVollstaendig = .offen ∧ formAm ⟨2017, 1, 1⟩ musterVollstaendig = .ja := by decide

/-- Haushaltsvoraussetzung: laufendes Jahr ohne Voraussetzung ist `nein`, mit Voraussetzung `offen`; ein anderes Jahr bleibt `offen`. -/
example : haushaltszulaessig true false = .nein ∧ haushaltszulaessig true true = .offen ∧
    haushaltszulaessig false false = .offen := by decide

/-- Lastschrift: eine fehlende Bedingung macht es `nein`, auch wenn die anderen `ja` sind. -/
example : lastschriftErmaechtigung true .ja .nein .ja = .nein ∧ lastschriftErmaechtigung true .ja .ja .ja = .offen ∧
    lastschriftErmaechtigung false .ja .ja .nein = .offen := by decide

/-- Ein fehlender Nachweis ist `nein`; ein Vermerk ohne Unterschrift ist `nein`; ein vollständiger Vermerk ist nur `offen`. -/
example : barauszahlungNichtAusgeschlossen .keiner = .nein ∧
    barauszahlungNichtAusgeschlossen (.vermerk true true false) = .nein ∧
    barauszahlungNichtAusgeschlossen (.vermerk true true true) = .offen := by decide

/-- Ein Barauszahlungsnachweis mit einer fehlenden Angabe (hier der Zahlungsgrund) ist `nein`. -/
example : barauszahlungNichtAusgeschlossen
    (.bestaetigung { name := true, betrag := true, zahlungsgrund := false, ortUndTag := true, unterschrift := true }) = .nein := by
  decide

/-- Die Barauszahlung ist nie `ja`: die Vorschrift sagt nur, was notwendig ist. -/
theorem tir_barauszahlung_nie_ja (n : Nachweis) : barauszahlungNichtAusgeschlossen n ≠ .ja := by
  unfold barauszahlungNichtAusgeschlossen
  split <;> simp

/-- Die Form ist nur `ja`, wenn jede der genannten Angaben (ohne die Bedingung für Sammelanweisungen) vorliegt (§ 6 Abs 2, § 7 Abs 1 und 2). -/
theorem tir_formGemaess_ja_nur_mit_allen (a : Anordnung) (h : formGemaess a = .ja) :
    a.klausel = true ∧ a.befugterUnterschrieben = true ∧ a.zweitePersonBestaetigt = true ∧
      a.namenszugUndDatum = true ∧ a.bestaetigungVorAnordnung = true := by
  unfold formGemaess at h
  split at h <;> simp_all

end AustrianLawLean.TirBGV.Zahlungen
