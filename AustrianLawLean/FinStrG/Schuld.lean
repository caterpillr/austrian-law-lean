import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.JGG.Strafmuendigkeit
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Strafbarkeit

/-!
# Schuld im Finanzstrafrecht (§§ 6 bis 10 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 6 `NOR40088708`, § 7 `NOR40254858`, § 8 `NOR40173948`, § 9 `NOR40173949`, § 10 `NOR12043041`.

* **§ 6:** „Strafbar ist nur, wer schuldhaft handelt.“
* **§ 7:** „(1) Wer zur Zeit der Tat wegen einer Geisteskrankheit, wegen einer geistigen Behinderung, wegen einer tiefgreifenden Bewußtseinsstörung oder wegen einer anderen schweren, einem dieser Zustände gleichwertigen seelischen Störung
  unfähig ist, das Unrecht seiner Tat einzusehen oder nach dieser Einsicht zu handeln, handelt nicht schuldhaft. (2) Nicht strafbar ist, wer zur Zeit der Tat das 14. Lebensjahr noch nicht vollendet hat. (3) Ist der Täter zur Zeit der Tat
  zwar 14, aber noch nicht 18 Jahre alt, so ist er nicht strafbar, wenn er aus bestimmten Gründen noch nicht reif genug ist, das Unrecht der Tat einzusehen oder nach dieser Einsicht zu handeln.“
* **§ 8 Abs 1 und 3:** im Kopf von `FinStrG/Tatbestand.lean`. **§ 8 Abs 2 Satz 2:** „Fahrlässig handelt auch, wer es für möglich hält, daß er einen solchen Sachverhalt verwirkliche, ihn aber nicht herbeiführen will.“
* **§ 9:** „Dem Täter wird weder Vorsatz noch Fahrlässigkeit zugerechnet, wenn ihm bei einer Tat ein entschuldbarer Irrtum unterlief, der ihn das Vergehen oder das darin liegende Unrecht nicht erkennen ließ; ist der Irrtum unentschuldbar, so
  ist dem Täter grobe Fahrlässigkeit zuzurechnen. Dem Täter wird Fahrlässigkeit auch dann nicht zugerechnet, wenn ihm bei der Tat eine entschuldbare Fehlleistung unterlief.“
* **§ 10:** „Eine Tat ist nicht strafbar, wenn sie durch Notstand (§ 10 StGB) entschuldigt oder, obgleich sie dem Tatbild eines Finanzvergehens entspricht, vom Gesetz geboten oder erlaubt ist.“

## Ältere Fassungen

* **§ 7 Abs 3:** Die Reifeprüfung reichte vom 1. Jänner 1989 bis 25. Juni 2002 (`NOR12049659`) bis zum 19. Geburtstag, davor (`NOR12043038`) und seit 26. Juni 2002 (`NOR40032066`) bis zum 18. In **Abs 1** heißt es seit 22. Juli 2023
  „geistigen Behinderung“, davor „Schwachsinns“; das Modell behandelt beides gleich.
* **§ 8 Abs 3 und § 9:** Grobe Fahrlässigkeit gibt es seit 1. Jänner 2016. Davor (`NOR12043039`, `NOR12043040`) machte der unentschuldbare Irrtum „Fahrlässigkeit“, und § 34 Abs 1 (`NOR40123219`) lautete: „Der
  fahrlässigen Abgabenverkürzung macht sich schuldig, wer die im § 33 Abs. 1 bezeichnete Tat fahrlässig begeht“. Jede Fahrlässigkeit war also strafbar. Das Modell gibt für diese Taten `fahrlaessigAlt` aus, nie leichte Fahrlässigkeit im heutigen Sinn.
* Taten vor dem 1. Jänner 1976 sind nicht verglichen; jede Funktion mit Tattag antwortet dort `offen`.

## Rechtsprechung

Abfragen am 23. Dezember 2026: ‚FinStrG § 6‘ bis ‚§ 10‘ bei OGH und VwGH, dazu im Volltext ‚entschuldbare Fehlleistung‘ (VwGH 21 Treffer) und ‚§ 7 Abs 3 FinStrG‘ (Justiz 0). Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH RS0132727:** »Ein Irrtum über den Umfang abgabenrechtlicher Erklärungspflichten betrifft ein normatives Tatbestandsmerkmal und ist als Kehrseite des Tatbildvorsatzes von § 8 Abs 1 FinStrG (nicht etwa von § 9 FinStrG) erfasst«. Wer
  so irrt, hat keinen Vorsatz; die Eingabe `irrtum` ist dann `keiner`, die Schuldform ergibt sich aus § 8.
* **OGH RS0086084:** »ein erst nach Vollendung der Tat gefaßter Vorsatz (dolus superveniens) genügt - auch im Fall nachträglicher Billigung eines zunächst fahrlässig herbeigeführten Erfolges - nicht.«
* **VwGH Ra 2017/15/0059:** Ein nicht entschuldbarer Rechtsirrtum »schließt nach § 9 FinStrG Vorsatz aus und bewirkt lediglich das Vorliegen von (grober) Fahrlässigkeit.« (`unentschuldbarer_irrtum_kein_vorsatz`)
* **OGH RS0086153:** »Ein (angeblicher) Rechtsirrtum ist für den - nur auf den Sachverhalt bezogenen - Vorsatz ohne jeden Belang.« Der Vorsatz nach § 8 bleibt also bestehen; § 9 rechnet ihn nicht zu.
* **VwGH 2005/14/0077:** Der Irrtum nur über die Strafbarkeit ist »finanzstrafrechtlich unbeachtlich«: Eingabe `keiner`.
* **VwGH 99/14/0248:** Dass jemand den Betrieb aufrecht erhalten wollte, ist kein entschuldigender Notstand.
* **OGH RS0103987** (zum JGG): Am 14. Geburtstag ist der Täter noch nicht strafmündig, erst am Tag danach. Zu § 7 FinStrG ist keine eigene Entscheidung gefunden; das Modell zählt gleich, auch beim 18. Geburtstag (**Lesart**: der Wortlaut des
  Abs 2 ist derselbe wie im JGG).

## Befunde

* **Ein unentschuldbarer Irrtum schließt die Abgabenhinterziehung aus, nicht jede Strafe** (`irrtum_folgen_tatbestand`): Seit 2016 bleibt die grob fahrlässige Abgabenverkürzung (§ 34). Bei der Umsatzsteuer-Voranmeldung bleibt nach §§ 33, 34 nichts.
* **Eine entschuldbare Fehlleistung hilft nur bei Fahrlässigkeit** (`fehlleistung_nur_fahrlaessigkeit`), der Vorsatz bleibt.
* **Bewusste Fahrlässigkeit ist kein Vorsatz, kann aber grob sein** (`schuldform_faelle`): Wer die Verkürzung für möglich hält, sich aber nicht damit abfindet, handelt fahrlässig. War das ungewöhnlich und auffallend sorgfaltswidrig, ist es grobe
  Fahrlässigkeit; § 8 Abs 3 verlangt nicht, dass er die Gefahr übersah.
* **Fahrlässige Verkürzungen aus der Zeit vor 2016 sind heute nur bei grober Fahrlässigkeit strafbar** (`altfahrlaessigkeit_faelle`): Zur Tatzeit genügte jede Fahrlässigkeit, bei einer Entscheidung seit 2016 ist das neue Recht günstiger, wenn es die
  Tat nicht mehr straft (§ 4 Abs 2). § 265 Abs 1x lässt die alte Fassung nicht weiter gelten.

**Wortlautfrage:** § 9 rechnet beim unentschuldbaren Irrtum „grobe Fahrlässigkeit“ zu, ohne danach zu fragen, ob der Täter sonst vorsätzlich oder nur leicht fahrlässig handelte. Das Modell nimmt den Text beim Wort (`irrtum_hebt_leichte_an`); eine
Entscheidung zu leichter Fahrlässigkeit mit unentschuldbarem Irrtum ist nicht gefunden.

**Lesart zur Fehlleistung:** Unterlief dem Täter neben dem unentschuldbaren Irrtum eine entschuldbare Fehlleistung, hebt sie nach dem Modell auch die nach Satz 1 zugerechnete Fahrlässigkeit auf. Dafür spricht „auch dann nicht“ in § 9 Satz 2.
**Gegenlesart:** Satz 1 rechnet die grobe Fahrlässigkeit zwingend zu, und Satz 2 betrifft nur Taten ohne solchen Irrtum. Eine Entscheidung dazu ist nicht gefunden.

## Nicht modelliert

* Wann Irrtum oder Fehlleistung entschuldbar sind; Beweis des Vorsatzes; berufstypische Sorgfalt von Steuerberatern.
* Strafmilderung bei verminderter Zurechnungsfähigkeit und die Sonderregeln für Jugendliche (§ 24 FinStrG).
* Das Vorrecht der Notare, Rechtsanwälte und Wirtschaftstreuhänder nach § 34 Abs 3 in der Fassung bis Ende 2015 (strafbar nur bei schwerem Verschulden) und die Höhe der Strafe für Altfälle.
* § 10 Abs 2 Satz 2 StGB (irrtümliche Annahme des Notstands).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 10 FinStrG (Schuld, Alter, Vorsatz und Fahrlässigkeit, Irrtum, Fehlleistung, Notstand), OGH RS0132727, RS0086084, RS0086153, RS0103987, VwGH Ra 2017/15/0059, 2005/14/0077, 99/14/0248 | `alter_grenztage`, `schuldform_faelle`, `zurechnung_fassungen`, `unentschuldbarer_irrtum_kein_vorsatz`, `irrtum_folgen_tatbestand`, `altfahrlaessigkeit_faelle`

namespace AustrianLawLean.FinStrG.Schuld

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open Geltung
open Tatbestand (Schuldform)

/-! ## Alter und Zurechnungsfähigkeit (§ 7) -/

/-- § 7 Abs 3: Bis zu welchem vollendeten Lebensjahr reicht die Reifeprüfung am Tag der Tat? 19 vom 1. Jänner 1989 bis 25. Juni 2002, sonst 18. -/
def reifegrenze (tat : Datum) : Nat := if seit .unter19 tat && !seit .unter18 tat then 19 else 18

/-- § 7 Abs 2 und 3: Schließt das Alter die Strafbarkeit aus? `reifeFehlt`: aus bestimmten Gründen noch nicht reif genug (zählt nur bei Jugendlichen). -/
def alterSchliesstAus (geb tat : Datum) (reifeFehlt : Wertung) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen
  else if !JGG.Strafmuendigkeit.strafmuendigAmTag geb tat then .ja
  else if !Datum.vollendetNachAblauf geb tat (reifegrenze tat) then reifeFehlt
  else .nein

/-- § 7: Ist der Täter schuldunfähig oder wegen seines Alters nicht strafbar? Abs 1 fragt dasselbe wie § 11 StGB (`StGB.Strafbarkeit.zurechnungsunfaehigW`). -/
def nichtSchuldfaehig (geb tat : Datum) (zustand : StGB.Strafbarkeit.Zustand) (einsichtsunfaehig handlungsunfaehig reifeFehlt : Wertung) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen else Wertung.oder (alterSchliesstAus geb tat reifeFehlt) (StGB.Strafbarkeit.zurechnungsunfaehigW zustand einsichtsunfaehig handlungsunfaehig)

/-- Grenztage: Am 14. Geburtstag ist die Tat noch nicht strafbar, am Tag danach kommt es auf die Reife an, nach dem 18. Geburtstag nicht mehr. Vom 1. Jänner 1989 bis 25. Juni 2002 lag die obere Grenze beim 19. Geburtstag. -/
theorem alter_grenztage :
    alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 10⟩ .nein = .ja ∧ alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .nein = .nein ∧
    alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .ja = .ja ∧ alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .offen = .offen ∧
    alterSchliesstAus ⟨2006, 5, 10⟩ ⟨2024, 5, 10⟩ .ja = .ja ∧ alterSchliesstAus ⟨2006, 5, 10⟩ ⟨2024, 5, 11⟩ .ja = .nein ∧
    alterSchliesstAus ⟨1984, 1, 1⟩ ⟨2002, 6, 25⟩ .ja = .ja ∧ alterSchliesstAus ⟨1984, 1, 1⟩ ⟨2002, 6, 26⟩ .ja = .nein ∧
    alterSchliesstAus ⟨1970, 6, 1⟩ ⟨1988, 12, 31⟩ .ja = .nein ∧ alterSchliesstAus ⟨1970, 6, 1⟩ ⟨1989, 1, 1⟩ .ja = .ja ∧
    alterSchliesstAus ⟨1980, 5, 10⟩ ⟨1999, 5, 10⟩ .ja = .ja ∧ alterSchliesstAus ⟨1980, 5, 10⟩ ⟨1999, 5, 11⟩ .ja = .nein ∧
    alterSchliesstAus ⟨1950, 5, 10⟩ ⟨1976, 1, 1⟩ .ja = .nein ∧ alterSchliesstAus ⟨1950, 5, 10⟩ ⟨1975, 12, 31⟩ .ja = .offen := by
  decide +kernel

/-- **Satz (§ 7 Abs 2):** Wer bei der Tat noch nicht strafmündig ist, ist nie strafbar, was auch immer über Reife und Zustand gilt (Taten seit 1. Jänner 1976). -/
theorem unmuendig_nie_schuldfaehig (geb tat : Datum) (h76 : Datum.lt tat ⟨1976, 1, 1⟩ = false) (h : JGG.Strafmuendigkeit.strafmuendigAmTag geb tat = false) (z : StGB.Strafbarkeit.Zustand) (e u r : Wertung) : nichtSchuldfaehig geb tat z e u r = .ja := by
  simp [nichtSchuldfaehig, alterSchliesstAus, h, h76, Wertung.oder]

/-- Erwachsene: Ohne einen Zustand des Abs 1 schuldfähig, mit Zustand entscheidet die Unfähigkeit. -/
theorem erwachsener_faelle :
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .keiner .ja .ja .ja = .nein ∧ nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .ja .nein .nein = .ja ∧
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .nein .ja .nein = .ja ∧ nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .nein .nein .nein = .nein ∧
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .offen .nein .nein = .offen ∧
    nichtSchuldfaehig ⟨1950, 1, 1⟩ ⟨1976, 1, 1⟩ .geisteskrankheit .ja .nein .nein = .ja ∧ nichtSchuldfaehig ⟨1950, 1, 1⟩ ⟨1975, 12, 31⟩ .geisteskrankheit .ja .nein .nein = .offen := by
  decide +kernel

/-! ## Vorsatz und Fahrlässigkeit (§ 8) -/

/-- Wie sicher der Täter damit rechnete, das Tatbild zu verwirklichen. -/
inductive Vorstellung where
  /-- Er erkannte die Möglichkeit nicht. -/
  | keine
  /-- Er hielt es für möglich, aber nicht ernstlich (§ 8 Abs 2 Satz 2). -/
  | moeglich
  /-- Er hielt es ernstlich für möglich (§ 8 Abs 1). -/
  | ernstlichMoeglich
  /-- Er hielt es für gewiss (§ 33 Abs 2). -/
  | gewiss
  deriving DecidableEq, Repr

/-- Was der Täter bei der Tat wusste und wollte und wie sorgfältig er war. -/
structure InnereTatseite where
  vorstellung : Vorstellung
  /-- Er will den Sachverhalt verwirklichen. -/
  will : Bool
  /-- Er findet sich mit der Verwirklichung ab. -/
  abgefunden : Bool
  /-- Er lässt die gebotene, ihm mögliche und zumutbare Sorgfalt außer Acht. Zählt, wenn er die Möglichkeit deshalb nicht erkannte (§ 8 Abs 2 Satz 1). -/
  sorgfaltswidrig : Wertung
  /-- Er handelt ungewöhnlich und auffallend sorgfaltswidrig, sodass die Verwirklichung geradezu wahrscheinlich vorhersehbar war (§ 8 Abs 3). -/
  auffallend : Wertung
  deriving DecidableEq, Repr

/-- Musterfall: Der Täter wusste und wollte nichts und war sorgfältig. -/
def musterInnen : InnereTatseite := ⟨.keine, false, false, .nein, .nein⟩

/-- Was dem Täter zugerechnet wird. -/
inductive Zurechnung where
  /-- Eine Schuldform des geltenden Rechts. -/
  | schuld (s : Schuldform)
  /-- Fahrlässigkeit bei einer Tat vor dem 1. Jänner 2016, als das Gesetz grobe und leichte nicht unterschied. -/
  | fahrlaessigAlt
  /-- Weder Vorsatz noch Fahrlässigkeit: nicht schuldhaft (§ 6). -/
  | keine
  /-- Hängt von einer nicht entschiedenen Wertung ab, oder die Tat liegt vor dem 1. Jänner 1976. -/
  | offen
  deriving DecidableEq, Repr

/-- § 8: Handelte der Täter, der ohne Vorsatz handelte, fahrlässig? Bewusst (Abs 2 Satz 2) oder weil er die Möglichkeit aus Sorglosigkeit nicht erkannte (Satz 1). -/
def fahrlaessig (i : InnereTatseite) : Wertung := if i.vorstellung = .keine then i.sorgfaltswidrig else .ja

/-- § 8: Vorsatz, sonst Fahrlässigkeit, seit 1. Jänner 2016 geteilt in grobe und leichte. Grob kann auch die bewusste Fahrlässigkeit sein. -/
def schuldform (tat : Datum) (i : InnereTatseite) : Zurechnung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen
  else if i.vorstellung = .gewiss then .schuld .wissentlich
  else if i.will || (i.vorstellung = .ernstlichMoeglich && i.abgefunden) then .schuld .vorsatz
  else match fahrlaessig i with
    | .nein => .keine
    | .offen => .offen
    | .ja =>
      if !seit .grobeFahrlaessigkeit2016 tat then .fahrlaessigAlt
      else match i.auffallend with
        | .ja => .schuld .grobFahrlaessig
        | .nein => .schuld .leichtFahrlaessig
        | .offen => .offen

/-- Jede Stufe des § 8: ernstlich für möglich halten mit und ohne Abfinden, nicht ernstlich für möglich halten, Wollen, Gewissheit, Sorgfaltswidrigkeit, jeweils auch auffallend; vor 2016 ungeteilt; offene Wertungen. -/
theorem schuldform_faelle :
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .gewiss } = .schuld .wissentlich ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with will := true } = .schuld .vorsatz ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .ernstlichMoeglich, abgefunden := true } = .schuld .vorsatz ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .ernstlichMoeglich } = .schuld .leichtFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .moeglich, abgefunden := true } = .schuld .leichtFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .moeglich, auffallend := .ja } = .schuld .grobFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with vorstellung := .moeglich, auffallend := .offen } = .offen ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with sorgfaltswidrig := .ja } = .schuld .leichtFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with sorgfaltswidrig := .offen } = .offen ∧
    schuldform ⟨2016, 1, 1⟩ { musterInnen with sorgfaltswidrig := .ja, auffallend := .ja } = .schuld .grobFahrlaessig ∧
    schuldform ⟨2015, 12, 31⟩ { musterInnen with sorgfaltswidrig := .ja, auffallend := .ja } = .fahrlaessigAlt ∧
    schuldform ⟨2015, 12, 31⟩ { musterInnen with vorstellung := .moeglich } = .fahrlaessigAlt ∧
    schuldform ⟨2026, 12, 23⟩ musterInnen = .keine ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with abgefunden := true } = .keine ∧
    schuldform ⟨1976, 1, 1⟩ { musterInnen with will := true } = .schuld .vorsatz ∧ schuldform ⟨1975, 12, 31⟩ { musterInnen with will := true } = .offen := by
  decide +kernel

/-- **Satz:** Für eine Tat vor 2016 kommt nie grobe oder leichte Fahrlässigkeit im heutigen Sinn heraus: Eine ausgegebene Schuldform ist dort immer Vorsatz. -/
theorem vor2016_nur_vorsatz_als_schuldform (tat : Datum) (h : seit .grobeFahrlaessigkeit2016 tat = false) (i : InnereTatseite) (s : Schuldform) (hs : schuldform tat i = .schuld s) : s.istVorsatz = true := by
  unfold schuldform at hs
  repeat' split at hs
  all_goals first
    | (cases hs; rfl)
    | (simp_all; done)

/-! ## Irrtum und Fehlleistung (§ 9) -/

/-- § 9: Ein Irrtum, der den Täter das Vergehen oder das Unrecht nicht erkennen ließ. -/
inductive Irrtum where
  /-- Kein solcher Irrtum; auch: Irrtum nur über die Strafbarkeit (VwGH 2005/14/0077) oder über Erklärungspflichten (OGH RS0132727, betrifft schon den Vorsatz). -/
  | keiner
  | entschuldbar
  | unentschuldbar
  /-- Es liegt ein Irrtum vor; ob er entschuldbar ist, ist nicht entschieden. -/
  | entschuldbarkeitOffen
  deriving DecidableEq, Repr

/-- Die Fahrlässigkeit, die § 9 beim unentschuldbaren Irrtum zurechnet: seit 1. Jänner 2016 grobe, davor schlicht Fahrlässigkeit. -/
def irrtumsfahrlaessigkeit (tat : Datum) : Zurechnung := if seit .grobeFahrlaessigkeit2016 tat then .schuld .grobFahrlaessig else .fahrlaessigAlt

/-- § 9 Satz 2: Eine entschuldbare Fehlleistung schließt Fahrlässigkeit aus, Vorsatz nicht. -/
def mitFehlleistung (z : Zurechnung) (fehlleistung : Wertung) : Zurechnung :=
  match z with
  | .schuld .wissentlich | .schuld .vorsatz | .keine | .offen => z
  | .schuld .grobFahrlaessig | .schuld .leichtFahrlaessig | .fahrlaessigAlt =>
    match fehlleistung with
    | .ja => .keine
    | .nein => z
    | .offen => .offen

/-- § 9: Was wird dem Täter zugerechnet, für den sich nach § 8 `z` ergibt (`schuldform`)? Dass die Fehlleistung auch beim unentschuldbaren Irrtum hilft, ist eine Lesart (Kopf). Vor dem 1. Jänner 1976 `offen`. -/
def zurechnung (tat : Datum) (z : Zurechnung) (i : Irrtum) (fehlleistung : Wertung) : Zurechnung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen
  else match i with
    | .keiner => mitFehlleistung z fehlleistung
    | .entschuldbar => .keine
    | .unentschuldbar => mitFehlleistung (irrtumsfahrlaessigkeit tat) fehlleistung
    | .entschuldbarkeitOffen => if fehlleistung = .ja then .keine else .offen

/-- Irrtum und Fehlleistung in jeder Verbindung, vor und seit 2016. Ist der Irrtum offen, die Fehlleistung aber entschuldbar, steht das Ergebnis fest: Zu Vorsatz führt der Weg nicht mehr. -/
theorem zurechnung_fassungen :
    zurechnung ⟨2016, 1, 1⟩ (.schuld .vorsatz) .unentschuldbar .nein = .schuld .grobFahrlaessig ∧ zurechnung ⟨2015, 12, 31⟩ (.schuld .vorsatz) .unentschuldbar .nein = .fahrlaessigAlt ∧
    zurechnung ⟨2026, 12, 23⟩ (.schuld .vorsatz) .entschuldbar .nein = .keine ∧ zurechnung ⟨2026, 12, 23⟩ (.schuld .vorsatz) .keiner .nein = .schuld .vorsatz ∧
    zurechnung ⟨2026, 12, 23⟩ (.schuld .grobFahrlaessig) .keiner .ja = .keine ∧ zurechnung ⟨2026, 12, 23⟩ (.schuld .grobFahrlaessig) .keiner .nein = .schuld .grobFahrlaessig ∧
    zurechnung ⟨2026, 12, 23⟩ (.schuld .grobFahrlaessig) .keiner .offen = .offen ∧ zurechnung ⟨2026, 12, 23⟩ (.schuld .vorsatz) .unentschuldbar .ja = .keine ∧
    zurechnung ⟨2015, 12, 31⟩ .fahrlaessigAlt .keiner .ja = .keine ∧ zurechnung ⟨2015, 12, 31⟩ .fahrlaessigAlt .keiner .nein = .fahrlaessigAlt ∧
    zurechnung ⟨2026, 12, 23⟩ (.schuld .vorsatz) .entschuldbarkeitOffen .nein = .offen ∧ zurechnung ⟨2026, 12, 23⟩ (.schuld .vorsatz) .entschuldbarkeitOffen .ja = .keine ∧
    zurechnung ⟨1976, 1, 1⟩ (.schuld .vorsatz) .keiner .nein = .schuld .vorsatz ∧ zurechnung ⟨1975, 12, 31⟩ (.schuld .vorsatz) .keiner .nein = .offen := by
  decide +kernel

/-- **Satz (§ 9 Satz 1, VwGH Ra 2017/15/0059):** Wer in einem beachtlichen Irrtum handelte, dem wird nie Vorsatz zugerechnet, ob der Irrtum entschuldbar war oder nicht. -/
theorem unentschuldbarer_irrtum_kein_vorsatz (tat : Datum) (z : Zurechnung) (s : Schuldform) (i : Irrtum) (hi : i ≠ .keiner) (f : Wertung) (h : zurechnung tat z i f = .schuld s) : s.istVorsatz = false := by
  cases h76 : Datum.lt tat ⟨1976, 1, 1⟩ <;> cases hs : seit .grobeFahrlaessigkeit2016 tat <;> cases i <;> cases f <;>
    simp [zurechnung, irrtumsfahrlaessigkeit, mitFehlleistung, h76, hs] at h hi <;> subst h <;> rfl

/-- **Satz (§ 9 Satz 2):** Ohne Irrtum bleibt der Vorsatz trotz entschuldbarer Fehlleistung; Fahrlässigkeit entfällt. -/
theorem fehlleistung_nur_fahrlaessigkeit (tat : Datum) (h : Datum.lt tat ⟨1976, 1, 1⟩ = false) (s : Schuldform) :
    zurechnung tat (.schuld s) .keiner .ja = if s.istVorsatz then .schuld s else .keine := by
  cases s <;> simp [zurechnung, mitFehlleistung, h, Schuldform.istVorsatz]

/-- Die Wortlautfrage des § 9: Auch dem nur leicht Fahrlässigen wird beim unentschuldbaren Irrtum nach dem Text grobe Fahrlässigkeit zugerechnet. -/
theorem irrtum_hebt_leichte_an : zurechnung ⟨2026, 12, 23⟩ (.schuld .leichtFahrlaessig) .unentschuldbar .nein = .schuld .grobFahrlaessig := by
  decide +kernel

/-! ## Fahrlässige Verkürzung vor 2016 (§ 34 alter Fassung mit § 4 Abs 2) -/

/-- § 34 Abs 1 in der Fassung bis Ende 2015 mit § 4 Abs 2: Darf wegen einer fahrlässig bewirkten Verkürzung aus dieser Zeit (Fall `fahrlaessigAlt`) gestraft werden? Zur Tatzeit war jede Fahrlässigkeit strafbar. Bei einer Entscheidung seit
    1. Jänner 2016 muss sie auch nach neuem Recht grob sein, sonst ist das neue Recht günstiger. `grobNachNeuemRecht`: auffallende Sorgfaltswidrigkeit oder unentschuldbarer Irrtum. Vor 1976 und für Taten seit 2016 ist die Frage nicht gestellt: `offen`. -/
def altfahrlaessigkeitStrafbar (tat entscheidung : Datum) (grobNachNeuemRecht : Wertung) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ || seit .grobeFahrlaessigkeit2016 tat then .offen
  else strafeZulaessig .andere tat .ja (if seit .grobeFahrlaessigkeit2016 entscheidung then grobNachNeuemRecht else .ja)

/-- Tat vom 31. Dezember 2015: Entscheidung noch am selben Tag nach altem Recht; ab 1. Jänner 2016 nur bei grober Fahrlässigkeit strafbar. -/
theorem altfahrlaessigkeit_faelle :
    altfahrlaessigkeitStrafbar ⟨2015, 12, 31⟩ ⟨2015, 12, 31⟩ .nein = .ja ∧ altfahrlaessigkeitStrafbar ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ .nein = .nein ∧
    altfahrlaessigkeitStrafbar ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ .ja = .ja ∧ altfahrlaessigkeitStrafbar ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ .offen = .offen ∧
    altfahrlaessigkeitStrafbar ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ .ja = .offen ∧ altfahrlaessigkeitStrafbar ⟨1976, 1, 1⟩ ⟨1980, 1, 1⟩ .nein = .ja ∧
    altfahrlaessigkeitStrafbar ⟨1975, 12, 31⟩ ⟨1980, 1, 1⟩ .nein = .offen := by
  decide +kernel

/-- **Befund (§ 9 mit §§ 33, 34):** Die Abgabenverkürzung bei der Jahreserklärung ist mit unentschuldbarem Irrtum seit 2016 eine grob fahrlässige Verkürzung; bei der Umsatzsteuer-Voranmeldung
    sind §§ 33 und 34 nicht erfüllt. -/
theorem irrtum_folgen_tatbestand :
    zurechnung ⟨2026, 12, 23⟩ (.schuld .wissentlich) .unentschuldbar .nein = .schuld .grobFahrlaessig ∧
    Tatbestand.ergebnis { schuld := .grobFahrlaessig } = .grobFahrlaessigeVerkuerzung ∧
    Tatbestand.ergebnis { weg := .voranmeldung, schuld := .grobFahrlaessig } = .tatbestandNichtErfuellt .wissentlichkeitFehlt := by
  decide +kernel

/-! ## Notstand, Gebot und Erlaubnis (§ 10) -/

/-- § 10: Ist die Tat nicht strafbar, weil sie durch Notstand (§ 10 StGB) entschuldigt oder vom Gesetz geboten oder erlaubt ist? Vor dem 1. Jänner 1976 `offen`. -/
def nachParagraph10Straflos (tat : Datum) (n : Option StGB.AllgemeinerTeil.NotstandLage) (gebotenOderErlaubt : Wertung) : Wertung :=
  if Datum.lt tat ⟨1976, 1, 1⟩ then .offen else Wertung.oder (ofBool (n.any StGB.AllgemeinerTeil.entschuldigterNotstand)) gebotenOderErlaubt

/-- Notstand mit allen Voraussetzungen, ohne Verhältnismäßigkeit, kein Notstand, gesetzliche Erlaubnis gegeben und offen. -/
theorem paragraph10_faelle :
    nachParagraph10Straflos ⟨2026, 12, 23⟩ (some ⟨true, true, true, false⟩) .nein = .ja ∧ nachParagraph10Straflos ⟨2026, 12, 23⟩ (some ⟨true, false, true, false⟩) .nein = .nein ∧
    nachParagraph10Straflos ⟨2026, 12, 23⟩ none .nein = .nein ∧ nachParagraph10Straflos ⟨2026, 12, 23⟩ none .ja = .ja ∧ nachParagraph10Straflos ⟨2026, 12, 23⟩ none .offen = .offen ∧
    nachParagraph10Straflos ⟨1976, 1, 1⟩ none .ja = .ja ∧ nachParagraph10Straflos ⟨1975, 12, 31⟩ none .ja = .offen := by
  decide +kernel

end AustrianLawLean.FinStrG.Schuld
