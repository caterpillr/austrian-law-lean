import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitsschutzausschuss (§§ 88, 88a, 101a ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 88 (`NOR40166428`), § 88a (`NOR40026479`), § 101a (`NOR40262246`).

* **Ab wann:** ab 100 regelmäßig Beschäftigten in der Arbeitsstätte. Sind mindestens drei Viertel der Arbeitsplätze Büroarbeitsplätze oder ähnlich ungefährlich, erst ab 250.
* **Wie oft:** nach Bedarf, mindestens einmal im Kalenderjahr. Ein Drittel der Mitglieder kann eine Sitzung verlangen.
* **Einladung:** mindestens drei Wochen vorher absenden, mit Tagesordnung und Unterlagen.
* **Mehrere große Standorte:** Dann braucht es zusätzlich einen zentralen Ausschuss am Sitz des Unternehmens. Er tagt mindestens einmal im Jahr, die Einladung geht vier Wochen vorher hinaus.
* **Nach einer Betriebsübergabe:** Zwei Jahre lang genügt insgesamt eine Sitzung, und Vorsitz, Einladung und Protokoll brauchen keine bestimmte Form. Auch die Meldung einer Sicherheitsvertrauensperson an das Arbeitsinspektorat hat dann zwei Jahre Zeit.
* **Seit wann:** § 88 gilt in dieser Fassung seit 1. Jänner 2015, § 88a seit 1. Jänner 2002, § 101a seit 1. Jänner 2024. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §88`, `§88a` und `§101a`, kein Treffer.

## Zweifel

* **Was eine Betriebsübergabe ist:** sagt § 101a nicht. Ob sie vorliegt, ist eine Eingabe.
* **Dringende Sitzung:** § 88 Abs 5 verlangt eine Sitzung, wenn es die Verhältnisse erfordern, und zugleich eine Einladung drei Wochen vorher. Eine Ausnahme für Eilfälle nennt er nicht.
* **Weniger als drei Wochen Einladungsfrist:** Was dann für die Sitzung gilt, sagt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10008910/p88/abs2: Aufgaben des Ausschusses.
* @nicht-modelliert 10008910/p88/abs6: Beiziehung von Sachverständigen und Arbeitsinspektorat.
* @nicht-modelliert 10008910/p88/abs8/satz2: schriftliche Berichte als Beilage.
* @nicht-modelliert 10008910/p88a/abs1/satz2: Aufgaben des zentralen Ausschusses.
* @nicht-modelliert 10008910/p88a/abs1/satz3: Beratung über Arbeitsstätten ohne eigenen Ausschuss.
* @nicht-modelliert 10008910/p88a/abs4: Beiziehung von Personen aus Arbeitsstätten ohne Ausschuss.
* @nicht-modelliert 10008910/p88a/abs5/satz2: Einberufung in besonderen Fällen.
* @nicht-modelliert 10008910/p88a/abs7: Verweis auf Regeln für den lokalen Ausschuss.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 88, 88a, 101a ASchG: Arbeitsschutzausschuss ab 100 oder 250 Beschäftigten, Sitzungen, Einladung, zentraler Ausschuss, Betriebsübergabe | `ausschuss_ab_100`, `buero_erst_ab_250`, `einladung_drei_wochen`, `uebergabe_zwei_jahre_erleichtert`

namespace AustrianLawLean.ASchG.Arbeitsschutzausschuss

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Eine Arbeitsstätte eines Arbeitgebers. -/
structure Staette where
  /-- Regelmäßig Beschäftigte, samt Baustellen und auswärtigen Arbeitsstellen. -/
  beschaeftigte : Nat
  arbeitsplaetze : Nat
  /-- Davon Büroarbeitsplätze und Arbeitsplätze mit vergleichbaren Gefährdungen und Belastungen. -/
  bueroplaetze : Nat
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 2: Ab wie vielen Beschäftigten ist ein Ausschuss Pflicht? -/
def schwelle (s : Staette) : Nat := if 3 * s.arbeitsplaetze ≤ 4 * s.bueroplaetze then 250 else 100

/-- § 88 Abs 1: Muss der Arbeitgeber für diese Arbeitsstätte einen Arbeitsschutzausschuss einrichten?
    * @key 10008910/p88/abs1 -/
def pflicht (s : Staette) : Bool := decide (schwelle s ≤ s.beschaeftigte)

/-- § 88a Abs 1: Braucht der Arbeitgeber zusätzlich einen zentralen Ausschuss? Ja, wenn mindestens zwei seiner Arbeitsstätten einen Ausschuss brauchen.
    * @key 10008910/p88a/abs1/satz1 -/
def zentralPflicht (staetten : List Staette) : Bool := decide (2 ≤ (staetten.filter pflicht).length)

/-- Wer Mitglied sein kann. -/
inductive Person where
  /-- Arbeitgeber oder die von ihm beauftragte Person. -/
  | arbeitgeber
  | verantwortlicherBeauftragter
  /-- Sicherheitsfachkraft, bei mehreren deren Leitung. -/
  | sicherheitsfachkraft
  /-- Arbeitsmediziner, bei mehreren deren Leitung. -/
  | arbeitsmediziner
  | sicherheitsvertrauensperson
  /-- Ein Vertreter des Betriebsrats. -/
  | betriebsrat
  /-- Beschäftigte ohne eine dieser Aufgaben. -/
  | andereBeschaeftigte
  deriving DecidableEq, Repr

/-- § 88 Abs 3: Gehört diese Person dem Ausschuss an?
    * @key 10008910/p88/abs3 -/
def mitglied : Person → Bool
  | .andereBeschaeftigte => false
  | _ => true

/-- § 88 Abs 5 Satz 2: Muss der Arbeitgeber jedenfalls eine Sitzung einberufen? `verhaeltnisse`: Besondere Verhältnisse beim Arbeitnehmerschutz erfordern sie. `verlangen`: So viele von `mitglieder` Mitgliedern verlangen sie.
    * @key 10008910/p88/abs5/satz2 -/
def sitzungNoetig (verhaeltnisse : Wertung) (mitglieder verlangen : Nat) : Wertung :=
  oder verhaeltnisse (ofBool (0 < mitglieder && mitglieder ≤ 3 * verlangen))

/-- § 88 Abs 5 Satz 1: Genügen die Sitzungen in diesem Kalenderjahr für die Mindestzahl?
    * @key 10008910/p88/abs5/satz1
    * @key 10008910/p88a/abs5/satz1 -/
def mindestensEineSitzung (sitzungen : List Datum) (jahr : Nat) : Bool := sitzungen.any (fun s => s.jahr == jahr)

/-- § 101a: Ist an diesem Tag noch die Erleichterung nach einer Betriebsübergabe in Kraft? Sie dauert zwei Jahre ab der Übergabe. Ob der gleiche Tag zwei Jahre später noch dazugehört, ist `offen`. Das Gesetz gilt seit 1. Jänner 2024, für frühere Übergaben ist das Ergebnis `offen`.
    * @key 10008910/p101a/t1 -/
def erleichtert (uebergabe tag : Datum) : Wertung :=
  if tag.lt uebergabe then .nein
  else if uebergabe.lt ⟨2024, 1, 1⟩ then (if (uebergabe.plusJahre 2).lt tag then .nein else .offen)
  else if tag.lt (uebergabe.plusJahre 2) then .ja else if tag = uebergabe.plusJahre 2 then .offen else .nein

/-- § 101a Z 2: Genügen die Sitzungen in den zwei Jahren nach der Betriebsübergabe für die Mindestzahl? Eine genügt.
    * @key 10008910/p101a/z2/satz1 -/
def sitzungNachUebergabe (uebergabe : Datum) (sitzungen : List Datum) : Wertung :=
  sitzungen.foldl (fun w s => oder w (erleichtert uebergabe s)) .nein

/-- Art des Ausschusses. -/
inductive Ausschuss where
  | lokal
  | zentral
  deriving DecidableEq, Repr

/-- § 88 Abs 5 Satz 3 und § 88a Abs 6: letzter Tag, um die Einladung abzusenden.
    * @key 10008910/p88/abs5/satz3
    * @key 10008910/p88a/abs6/satz1 -/
def einladenBis (a : Ausschuss) (sitzung : Datum) : Datum :=
  Datum.ofTag (sitzung.toTag - (match a with | .lokal => 21 | .zentral => 28))

/-- Was die Einladung enthalten muss. -/
structure Einladung where
  ortUndZeit : Bool
  /-- Tagesordnung mit den vorgeschriebenen Berichten: im lokalen Ausschuss von Sicherheitsvertrauenspersonen und Präventivfachkräften, im zentralen von den lokalen Ausschüssen. -/
  tagesordnungMitBerichten : Bool
  unterlagen : Bool
  deriving DecidableEq, Repr

/-- § 88 Abs 5 und § 88a Abs 6 mit § 101a Z 2: Entspricht die Einladung dem Gesetz? `nachUebergabe`: Die Erleichterung nach § 101a gilt, sie betrifft nur den Ausschuss nach § 88.
    * @key 10008910/p88/abs5/z1
    * @key 10008910/p88/abs5/z2
    * @key 10008910/p88/abs5/z3
    * @key 10008910/p88a/abs6/z1
    * @key 10008910/p88a/abs6/z2
    * @key 10008910/p88a/abs6/z3
    * @key 10008910/p101a/z2/satz2 -/
def einladungRichtig (a : Ausschuss) (nachUebergabe : Wertung) (abgesendet sitzung : Datum) (e : Einladung) : Wertung :=
  let formell := ofBool (abgesendet.le (einladenBis a sitzung) && e.ortUndZeit && e.tagesordnungMitBerichten && e.unterlagen)
  match a with
  | .lokal => oder nachUebergabe formell
  | .zentral => formell

/-- § 88 Abs 4: Wer führt den Vorsitz? Nach einer Betriebsübergabe darf das zwei Jahre lang anders geregelt sein (§ 101a Z 2).
    * @key 10008910/p88/abs4 -/
def vorsitzRichtig (nachUebergabe : Wertung) (arbeitgeberOderBeauftragter : Bool) : Wertung := oder nachUebergabe (ofBool arbeitgeberOderBeauftragter)

/-- Protokoll über eine Sitzung. -/
structure Protokoll where
  /-- Ort, Datum, Dauer, Beratungsgegenstände und Namen der Anwesenden. -/
  eckdaten : Bool
  /-- Zusammenfassung der Standpunkte und Vorschläge, auch der abweichenden. -/
  standpunkteMitAbweichenden : Bool
  /-- Vom Vorsitz unterschrieben. -/
  unterschrieben : Bool
  /-- An alle Mitglieder verschickt. -/
  verschickt : Bool
  deriving DecidableEq, Repr

/-- § 88 Abs 7 und 8: Entspricht das Protokoll dem Gesetz?
    * @key 10008910/p88/abs7
    * @key 10008910/p88/abs8/satz1
    * @key 10008910/p88/abs8/satz3 -/
def protokollRichtig (nachUebergabe : Wertung) (p : Protokoll) : Wertung :=
  oder nachUebergabe (ofBool (p.eckdaten && p.standpunkteMitAbweichenden && p.unterschrieben && p.verschickt))

/-- § 88 Abs 8 Satz 4: Muss der Betrieb dem Arbeitsinspektorat das Protokoll vorlegen? Nur auf Verlangen. Nach einer Betriebsübergabe gilt Abs 8 zwei Jahre lang nicht.
    * @key 10008910/p88/abs8/satz4 -/
def protokollVorlegen (nachUebergabe : Wertung) (verlangt : Bool) : Wertung := und nachUebergabe.nicht (ofBool verlangt)

/-- § 101a Z 1: letzter Tag, um dem Arbeitsinspektorat eine Sicherheitsvertrauensperson nach einer Betriebsübergabe zu melden, ohne den strittigen Jahrestag.
    * @key 10008910/p101a/z1 -/
def vertrauenspersonMeldenBis (uebergabe : Datum) : Datum := Datum.ofTag ((uebergabe.plusJahre 2).toTag - 1)

/-- § 88a Abs 2 und 3: Zahl der Mitglieder des zentralen Ausschusses. `weitere`: weitere Vertreter des Arbeitgebers, höchstens zwei. `lokale`: Zahl der lokalen Ausschüsse. Wären es mehr als 20, sinkt die Zahl auf 20.
    * @key 10008910/p88a/abs2
    * @key 10008910/p88a/abs3 -/
def zentraleMitglieder (weitere lokale : Nat) : Nat :=
  let n := 1 + min weitere 2 + 3 + 3 * lokale
  if 20 < n then 2 + 3 + 15 else n

/-- **Ab 100 Beschäftigten:** In einer Werkstatt oder Fabrik braucht es dann einen Arbeitsschutzausschuss, bei 99 nicht. -/
theorem ausschuss_ab_100 : pflicht ⟨100, 100, 0⟩ = true ∧ pflicht ⟨99, 99, 0⟩ = false ∧ pflicht ⟨100, 100, 74⟩ = true := by decide

/-- **Im Büro erst ab 250:** Das gilt, wenn mindestens drei Viertel der Arbeitsplätze Büroarbeitsplätze oder ähnlich sind. -/
theorem buero_erst_ab_250 : pflicht ⟨249, 249, 249⟩ = false ∧ pflicht ⟨250, 250, 250⟩ = true ∧ pflicht ⟨200, 100, 75⟩ = false ∧ pflicht ⟨200, 100, 74⟩ = true := by decide

/-- **Zwei große Standorte:** Dann kommt ein zentraler Ausschuss dazu. Kleine Filialen zählen nicht mit. -/
theorem zentraler_ausschuss_ab_zwei : zentralPflicht [⟨100, 100, 0⟩, ⟨120, 120, 0⟩] = true ∧ zentralPflicht [⟨100, 100, 0⟩, ⟨30, 30, 0⟩, ⟨40, 40, 0⟩] = false := by decide

/-- **Wer dabei ist:** Arbeitgeber, Fachkräfte, Sicherheitsvertrauenspersonen und Betriebsrat. -/
theorem wer_im_ausschuss_sitzt :
    [Person.arbeitgeber, .verantwortlicherBeauftragter, .sicherheitsfachkraft, .arbeitsmediziner, .sicherheitsvertrauensperson, .betriebsrat].all mitglied = true ∧ mitglied .andereBeschaeftigte = false := by decide

/-- **Sitzung verlangen:** Ein Drittel der Mitglieder genügt, bei zehn Mitgliedern also vier. -/
theorem ein_drittel_kann_sitzung_verlangen :
    sitzungNoetig .nein 9 3 = .ja ∧ sitzungNoetig .nein 10 3 = .nein ∧ sitzungNoetig .nein 10 4 = .ja ∧ sitzungNoetig .ja 10 0 = .ja ∧ sitzungNoetig .offen 10 0 = .offen ∧ sitzungNoetig .nein 0 0 = .nein ∧ sitzungNoetig .nein 1 1 = .ja := by decide

/-- **Einmal im Jahr:** Eine Sitzung im Dezember 2026 zählt nicht für 2027. -/
theorem einmal_im_kalenderjahr : mindestensEineSitzung [⟨2026, 12, 20⟩] 2027 = false ∧ mindestensEineSitzung [⟨2026, 12, 20⟩, ⟨2027, 11, 5⟩] 2027 = true := by decide

/-- **Einladung:** Für eine Sitzung am 31. März 2027 muss sie bis 10. März hinaus, beim zentralen Ausschuss bis 3. März. -/
theorem einladung_drei_wochen :
    einladenBis .lokal ⟨2027, 3, 31⟩ = ⟨2027, 3, 10⟩ ∧ einladenBis .zentral ⟨2027, 3, 31⟩ = ⟨2027, 3, 3⟩ ∧ einladungRichtig .lokal .nein ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨true, true, true⟩ = .ja ∧ einladungRichtig .lokal .nein ⟨2027, 3, 11⟩ ⟨2027, 3, 31⟩ ⟨true, true, true⟩ = .nein ∧
    einladungRichtig .zentral .nein ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨true, true, true⟩ = .nein ∧ einladungRichtig .lokal .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨true, false, true⟩ = .nein ∧ einladungRichtig .lokal .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨false, true, true⟩ = .nein ∧ einladungRichtig .lokal .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨true, true, false⟩ = .nein := by decide +kernel

/-- **Protokoll:** Abweichende Meinungen müssen hinein, der Vorsitz unterschreibt, und alle Mitglieder bekommen es. -/
theorem protokoll_mit_abweichender_meinung :
    protokollRichtig .nein ⟨true, true, true, true⟩ = .ja ∧ protokollRichtig .nein ⟨true, false, true, true⟩ = .nein ∧ protokollRichtig .nein ⟨false, true, true, true⟩ = .nein ∧ protokollRichtig .nein ⟨true, true, false, true⟩ = .nein ∧ protokollRichtig .nein ⟨true, true, true, false⟩ = .nein ∧
    protokollVorlegen .nein true = .ja ∧ protokollVorlegen .nein false = .nein ∧ protokollVorlegen .ja true = .nein ∧ vorsitzRichtig .nein true = .ja ∧ vorsitzRichtig .nein false = .nein := by decide

/-- **Nach der Betriebsübergabe:** Zwei Jahre lang genügt insgesamt eine Sitzung, und Einladung, Vorsitz und Protokoll sind formfrei. Beim zentralen Ausschuss bleibt es bei der Einladung mit vier Wochen. -/
theorem uebergabe_zwei_jahre_erleichtert :
    erleichtert ⟨2026, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja ∧ erleichtert ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen ∧ erleichtert ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧ erleichtert ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧ erleichtert ⟨2023, 6, 1⟩ ⟨2025, 1, 1⟩ = .offen ∧ erleichtert ⟨2023, 6, 1⟩ ⟨2025, 6, 1⟩ = .offen ∧ erleichtert ⟨2023, 6, 1⟩ ⟨2025, 6, 2⟩ = .nein ∧ erleichtert ⟨2023, 12, 31⟩ ⟨2024, 6, 1⟩ = .offen ∧ erleichtert ⟨2024, 1, 1⟩ ⟨2024, 6, 1⟩ = .ja ∧
    sitzungNachUebergabe ⟨2026, 3, 1⟩ [⟨2027, 10, 5⟩] = .ja ∧ sitzungNachUebergabe ⟨2026, 3, 1⟩ [] = .nein ∧ sitzungNachUebergabe ⟨2026, 3, 1⟩ [⟨2028, 4, 1⟩] = .nein ∧ einladungRichtig .lokal .ja ⟨2027, 3, 30⟩ ⟨2027, 3, 31⟩ ⟨true, false, false⟩ = .ja ∧ einladungRichtig .zentral .ja ⟨2027, 3, 30⟩ ⟨2027, 3, 31⟩ ⟨true, true, true⟩ = .nein ∧
    protokollRichtig .ja ⟨false, false, false, false⟩ = .ja ∧ vorsitzRichtig .ja false = .ja ∧ vertrauenspersonMeldenBis ⟨2026, 3, 1⟩ = ⟨2028, 2, 29⟩ := by decide +kernel

/-- **Zentraler Ausschuss:** nie mehr als 20 Mitglieder. Bei zwei lokalen Ausschüssen und zwei weiteren Vertretern des Arbeitgebers sind es zwölf. -/
theorem zentral_hoechstens_20 :
    zentraleMitglieder 2 2 = 12 ∧ zentraleMitglieder 0 5 = 19 ∧ zentraleMitglieder 1 5 = 20 ∧ zentraleMitglieder 2 5 = 20 ∧ zentraleMitglieder 0 6 = 20 ∧ zentraleMitglieder 5 2 = 12 := by decide

/-- Der zentrale Ausschuss hat bei jeder Zahl lokaler Ausschüsse höchstens 20 Mitglieder. -/
theorem zentral_nie_ueber_20 (w l : Nat) : zentraleMitglieder w l ≤ 20 := by
  unfold zentraleMitglieder; dsimp only; split <;> omega

end AustrianLawLean.ASchG.Arbeitsschutzausschuss
