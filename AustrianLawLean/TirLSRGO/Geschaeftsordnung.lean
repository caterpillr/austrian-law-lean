import AustrianLawLean.Grundlagen.Datum

/-!
# Geschäftsordnung des Landessanitätsrates (Tirol): Besetzung, Einladung, Beschluss und Umlauf

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Tirol, Geschäftsordnung des Landessanitätsrates, Gesetzesnummer 20000716, in Kraft am Stichtag 2. Januar 2027
(Inkrafttreten nach § 9 Abs 1: mit dem Ablauf des Tages der Kundmachung; RIS-Angabe 20. April 2018). Dokumentnummern:
§ 2 `LTI40040913`, § 3 `LTI40040914`, § 4 `LTI40051742` (seit 21. Dezember 2024; davor eine frühere Fassung vom 20. April 2018 bis 20. Dezember 2024),
§ 5 `LTI40040916`, § 6 `LTI40040917`. Die Fassung des § 4 vor dem 21. Dezember 2024 ist nicht gelesen: die Funktionen zu § 4 geben dafür
`none`.

Fassung: Geschäftsordnung des Landessanitätsrates (Tirol), Gesetzesnummer `20000716`, in Kraft am Stichtag 2. Januar 2027: § 1 (`LTI40040912`), § 2 (`LTI40040913`), § 3 (`LTI40040914`), § 4 (`LTI40051742`), § 5 (`LTI40040916`), § 6 (`LTI40040917`), § 7 (`LTI40040918`), § 8 (`LTI40040919`), § 9 (`LTI40040920`).

Zitate (wörtlich; Quelle: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 2 Abs 1 Satz 1** (`LTI40040913`): „Der Landessanitätsrat besteht aus dem Landessanitätsdirektor und dreizehn weiteren von der Landesregierung“ (…) „für eine Funktionsperiode von vier Jahren zu bestellenden Mitgliedern.“
* **§ 4 Abs 3** (`LTI40051742`): „Die Einladung zur ordentlichen Sitzung ist mindestens sieben Tage vorher auszusenden.“
* **§ 4 Abs 8 Satz 2** (`LTI40051742`): „Für einen gültigen Umlaufbeschluss haben mehr als die Hälfte der Mitglieder, darunter jedenfalls der Vorsitzende oder sein Stellvertreter, binnen 7 Tagen bei der Geschäftsstelle ihre Stimme schriftlich abzugeben.“
* **§ 5 Abs 1** (`LTI40040916`): „Zur Beschlussfähigkeit ist die Anwesenheit von mindestens der Hälfte der Mitglieder, darunter jedenfalls der Vorsitzende oder sein Stellvertreter, erforderlich.“
* **§ 5 Abs 2** (`LTI40040916`): „Jedes Mitglied des Landessanitätsrates ist verpflichtet seine Stimme abzugeben; eine Stimmenthaltung ist nicht zulässig. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden, der zuletzt seine Stimme abgibt.“
* **§ 4 Abs 1 Satz 1** (`LTI40051742`): „Die ordentlichen Sitzungen finden zumindest viermal jährlich bzw. nach Bedarf auch öfter statt und sind nicht öffentlich.“

## Geltungsbeginn

Die Geschäftsordnung gilt seit 20. April 2018 (RIS). Sie ersetzt die Verordnung des Landeshauptmanns über eine Geschäftsordnung des
Landessanitätsrates, LGBl. Nr. 12/1953 (§ 9 Abs 2), die nicht modelliert ist. Vor dem 21. Dezember 2024 geben `umlaufGueltig` und `einladungFristgerecht`
keine Antwort (`none`); `pflichtSitzungenErfuellt` hat kein Datum und gilt nur für Kalenderjahre ab 2025.

## Rechtsprechung

Suche nach dem Titel der Geschäftsordnung (Vwgh, Lvwg, Vfgh): kein Rechtssatz und keine Entscheidung zu diesem Gesetz gefunden. Das Modell
stützt sich auf keine Entscheidung; die Lesarten stehen unten.

## Annahmen

* **Zählweise der Frist (§ 4 Abs 3) (Lesart):** `tageVorSitzung` ist die Zahl der Kalendertage von der Versendung bis zum Sitzungstag. Der Text
  sagt nicht, ob der Versandtag mitzählt.
* **Beginn der Umlauffrist (§ 4 Abs 8) (Lesart):** Der Text nennt keinen Anfang der „7 Tage“. Die Eingabe `tageBisStimme` zählt ab der
  Übersendung der Unterlagen.
* **Funktionsperiode (§ 2 Abs 1 und 2, § 3 Abs 2) (Lesart):** Die Periode ist die des Landessanitätsrates, nicht die der einzelnen Person: wer
  nachbestellt wird, ist für den Rest der Periode bestellt. Sie beginnt mit `periodenBeginn` (Eingabe) und endet vier Jahre später
  (`Datum.plusJahre`; ein 29. Februar, der im Ablaufjahr fehlt, rutscht auf den letzten Tag des Monats).
* **Stimmenzahl bei Umlauf (Lesart):** Eine Stimme zählt, wenn sie schriftlich bei der Geschäftsstelle eingeht; „abgegeben“ sind die Stimmen, nicht die Zustimmungen.
* **Umlauf: Ergebnis (Lesart):** `umlaufGueltig` prüft nur, ob der Umlauf zustande kommt (Zahl der Stimmen,
  Vorsitz, Frist). Angenommen ist der Antrag erst mit Stimmenmehrheit (§ 5 Abs 2); das rechnet die Funktion nicht.
* **Dringlichkeit (§ 4 Abs 8 Satz 1) nicht geprüft:** Der Umlauf setzt Dringlichkeit voraus; das Modell nimmt das als gegeben an und prüft es nicht.
* **Unmögliche Eingaben** (mehr Anwesende als Mitglieder, eine Stimme fehlt, eine Stimmenthaltung) geben `.unmoeglich` bzw. `none`, nie eine Antwort.

## Befunde

* **Beschlussfähig ist nur mit dem Vorsitz oder seiner Stellvertretung (`beschlussfaehig`):** Bei vierzehn Mitgliedern genügen sieben Anwesende,
  wenn darunter der Vorsitz oder die Stellvertretung ist (§ 5 Abs 1). Acht ohne Vorsitz reichen nicht, und auch volle Besetzung ohne den Vorsitz
  und ohne die Stellvertretung ist nicht beschlussfähig.
* **Keine Enthaltung, Gleichstand beim Vorsitz (`beschluss`):** Jedes anwesende Mitglied stimmt ab (§ 5 Abs 2). Bei vier zu vier entscheidet der
  Vorsitz. Eine Stimme, die fehlt, ist kein Beschluss, sondern eine unmögliche Eingabe.
* **Umlauf braucht mehr als die Hälfte und den Vorsitz (`umlaufGueltig`):** Acht von vierzehn Mitgliedern genügen, wenn der Vorsitz oder die
  Stellvertretung darunter ist und die Stimmen binnen sieben Tagen eingehen. Sieben genügen nicht. Der Umlauf ist nur in dringenden Angelegenheiten vorgesehen, und gültig heißt
  nicht angenommen: dafür braucht es die Stimmenmehrheit (§ 5 Abs 2).
* **Einladung sieben Tage vorher (`einladungFristgerecht`):** Für die ordentliche Sitzung reicht eine Einladung mit sieben Tagen Vorlauf. Für
  außerordentliche Sitzungen (§ 4 Abs 2) nennt der Text keine Frist; das Modell rechnet sie nicht.
* **Vier Sitzungen im Jahr sind die Mindestzahl (`pflichtSitzungenErfuellt`):** Die Pflicht gilt für das Kalenderjahr (Lesart).
* **Amtszeit mit Weiterführung (`imAmt`):** Nach vier Jahren bleiben die Mitglieder im Amt, bis neue bestellt sind (§ 2 Abs 1 Satz 2).

## Nicht modelliert

* **§ 1 (Aufgabe, Beratung):** keine Zahl, keine Frist.
* **§ 2 Abs 1 (Anforderungen nach § 62c Abs 2 des Tiroler Krankenanstaltengesetzes, Gesetzesnummer 20000190):** die Eignung der Mitglieder steht dort, nicht hier; nicht modelliert.
* **§ 2 Abs 2 (Widerruf der Bestellung nach Ausscheiden aus dem beruflichen Umfeld):** Tatsachenfrage mit Wertung; das Modell kennt keinen Widerruf.
* **§ 2 Abs 3 (Ehrenamt, Barauslagen):** keine Rechnung.
* **§ 3 (Vorsitz, Stellvertretung, geheime Wahl, Konstituierung):** Verfahren ohne Frist oder Zahl, das Ergebnis der Wahl ist eine Eingabe.
* **§ 4 Abs 2 (außerordentliche Sitzung), Abs 4 bis 7 (Tagesordnung, elektronische Zustellung, Teilnahmepflicht, Ablauf):** keine Zahl außer der Frist des Abs 3.
* **§ 4 Abs 9 (Videokonferenz, hybride Sitzung):** Verfahren; die Zählung der zugeschalteten Mitglieder ist eine Eingabe an `beschluss`.
* **§ 5 Abs 3 (Bekanntgabe des Ergebnisses):** Protokollpflicht.
* **§ 6 (Befangenheit, Verschwiegenheit):** Wertung (Befangenheit) und Entbindung durch das Regierungsmitglied; keine Zahl.
* **§ 7 (externe Experten, Arbeitsgruppen, Berichterstatter):** Ermessen.
* **§ 8 (Geschäftsstelle, Protokoll):** Organisation.
* **§ 9 Abs 2 (Außerkrafttreten der Verordnung LGBl. Nr. 12/1953):** Aufhebung; nur als Geltungsbeginn erwähnt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 4, 5 Geschäftsordnung des Landessanitätsrates Tirol | `beschlussfaehig`, `beschluss`, `umlaufGueltig`

namespace AustrianLawLean.TirLSRGO.Geschaeftsordnung

open AustrianLawLean.Grundlagen

/-- Ergebnis einer Abstimmung des Landessanitätsrates. `unmoeglich`: die Eingaben widersprechen dem Gesetz. -/
inductive Ergebnis where
  | angenommen
  | abgelehnt
  | nichtBeschlussfaehig
  | unmoeglich
  deriving DecidableEq, Repr

/-- Zahl der Mitglieder (§ 2 Abs 1 Satz 1): der Landessanitätsdirektor und dreizehn weitere Mitglieder. @key 20000716/p2/abs1
    @nicht-modelliert 20000716/p1: Aufgabe der Beratung, keine Zahl
    @nicht-modelliert 20000716/p2/abs2: Widerruf der Bestellung, Wertung der Tatsachen
    @nicht-modelliert 20000716/p2/abs3: Ehrenamt und Barauslagen, keine Rechnung -/
def mitgliederZahl : Nat := 1 + 13

theorem mitgliederZahl_vierzehn : mitgliederZahl = 14 := rfl

/-- Geltungsbeginn (RIS-Angabe des Inkrafttretens): 20. April 2018. § 9 Abs 1 setzt das Inkrafttreten mit dem Ablauf des Tages der Kundmachung an; der Kundmachungstag ist nicht gelesen. -/
def geltungsbeginn : Datum := { jahr := 2018, monat := 4, tag := 20 }

/-- Beginn der Fassung des § 4 (RIS-Angabe): 21. Dezember 2024. Für frühere Sitzungen und Umläufe gibt es keine Antwort. -/
def fassungParagraph4 : Datum := { jahr := 2024, monat := 12, tag := 21 }

/-- Beschlussfähigkeit (§ 5 Abs 1): mindestens die Hälfte der Mitglieder, darunter der Vorsitz oder seine Stellvertretung.
    `anwesend` ist die Zahl der anwesenden Mitglieder, `vorsitzOderStellv` ob darunter der Vorsitz oder die Stellvertretung ist.
    Mehr Anwesende als Mitglieder: `none`. @key 20000716/p5/abs1 -/
def beschlussfaehig (anwesend : Nat) (vorsitzOderStellv : Bool) : Option Bool :=
  if decide (mitgliederZahl < anwesend) then none
  else some (decide (mitgliederZahl ≤ 2 * anwesend) && vorsitzOderStellv)

/-- Beschluss (§ 5 Abs 2, § 4 Abs 7): jedes anwesende Mitglied stimmt ab, eine Enthaltung gibt es nicht (`ja + nein = anwesend`).
    Es entscheidet die Mehrheit der Stimmen; bei Gleichstand gibt die zuletzt abgegebene Stimme des Vorsitzes den Ausschlag (`vorsitzJa`).
    Ohne Beschlussfähigkeit (§ 5 Abs 1) kommt kein Beschluss zustande. Befangene Mitglieder (§ 6 Abs 1) stimmen nicht ab: der Aufrufer zählt sie nicht in `anwesend` und nicht in `ja + nein`; sonst gibt das Modell `unmoeglich`. @key 20000716/p5/abs2
    @nicht-modelliert 20000716/p4/abs7: Tagesordnung und Abstimmungsfolge, keine Zahl (Protokoll)
    @nicht-modelliert 20000716/p5/abs3: Verkündung und Protokoll des Ergebnisses, Verfahren
-/
def beschluss (anwesend ja nein : Nat) (vorsitzOderStellv vorsitzJa : Bool) : Ergebnis :=
  if decide (mitgliederZahl < anwesend) || (ja + nein != anwesend) then .unmoeglich
  else if !(beschlussfaehig anwesend vorsitzOderStellv == some true) then .nichtBeschlussfaehig
  else if nein < ja then .angenommen
  else if ja < nein then .abgelehnt
  else if vorsitzJa then .angenommen
  else .abgelehnt

/-- Umlaufbeschluss (§ 4 Abs 8 Satz 2): gültig, wenn mehr als die Hälfte der Mitglieder, darunter der Vorsitz oder seine Stellvertretung,
    binnen sieben Tagen die Stimme schriftlich abgibt. `tageBisStimme` zählt ab Übersendung (Lesart, siehe Annahmen).
    Das Datum ist der Tag des Umlaufs; vor der Fassung des § 4 gibt es keine Antwort (`none`).
    @key 20000716/p4/abs8
    @nicht-modelliert 20000716/p4/abs9: Videokonferenz, Zählung der zugeschalteten Mitglieder als Eingabe -/
def umlaufGueltig (datum : Datum) (abgegeben : Nat) (vorsitzOderStellv : Bool) (tageBisStimme : Nat) : Option Bool :=
  if datum.lt fassungParagraph4 then none
  else if decide (mitgliederZahl < abgegeben) then none
  else some (decide (mitgliederZahl < 2 * abgegeben) && vorsitzOderStellv && decide (tageBisStimme ≤ 7))

/-- Einladung zur ordentlichen Sitzung (§ 4 Abs 3): mindestens sieben Tage vorher auszusenden. `tageVorSitzung` ist die Zahl der
    Kalendertage von der Versendung bis zur Sitzung (Lesart: der Versandtag zählt nicht mit). Vor der Fassung des § 4: `none`.
    @key 20000716/p4/abs3
    @nicht-modelliert 20000716/p4/abs2: außerordentliche Sitzung auf Antrag, keine Frist im Text
    @nicht-modelliert 20000716/p4/abs4: Tagesordnung durch die Geschäftsstelle, Verfahren
    @nicht-modelliert 20000716/p4/abs5: elektronische Einladung und Unterlagen, Form
    @nicht-modelliert 20000716/p4/abs6: Teilnahmepflicht und Benachrichtigung bei Verhinderung, keine Zahl
-/
def einladungFristgerecht (sitzungsDatum : Datum) (tageVorSitzung : Nat) : Option Bool :=
  if sitzungsDatum.lt fassungParagraph4 then none
  else some (decide (7 ≤ tageVorSitzung))

/-- Mindestzahl der ordentlichen Sitzungen im Kalenderjahr (§ 4 Abs 1 Satz 1): zumindest viermal. @key 20000716/p4/abs1 -/
def pflichtSitzungenErfuellt (sitzungenZahl : Nat) : Bool := decide (4 ≤ sitzungenZahl)

/-- Ende der Funktionsperiode des Landessanitätsrates: vier Jahre (§ 2 Abs 1 Satz 1) ab ihrem Beginn (Lesart). @key 20000716/p2/abs1 -/
def funktionsendeAm (periodenBeginn : Datum) : Datum := periodenBeginn.plusJahre 4

/-- Im Amt am Tag `heute` (§ 2 Abs 1 Satz 2): innerhalb der Periode, danach bis zur Bestellung der neuen Mitglieder.
    @key 20000716/p2/abs1 -/
def imAmt (periodenBeginn heute : Datum) (neueBestellt : Bool) : Bool :=
  heute.lt (funktionsendeAm periodenBeginn) || !neueBestellt

/-! ## Beispiele und Sätze -/

example : beschlussfaehig 7 true = some true := by decide
example : beschlussfaehig 6 true = some false := by decide
example : beschlussfaehig 14 false = some false := by decide
example : beschlussfaehig 15 true = none := by decide

example : beschluss 8 4 4 true false = .abgelehnt := by decide
example : beschluss 8 4 4 true true = .angenommen := by decide
example : beschluss 8 3 4 true true = .unmoeglich := by decide
example : beschluss 6 4 2 true true = .nichtBeschlussfaehig := by decide

example : umlaufGueltig ⟨2025, 1, 10⟩ 8 true 7 = some true := by decide
example : umlaufGueltig ⟨2025, 1, 10⟩ 7 true 7 = some false := by decide
example : umlaufGueltig ⟨2025, 1, 10⟩ 8 true 8 = some false := by decide
example : umlaufGueltig ⟨2024, 12, 20⟩ 8 true 7 = none := by decide

example : einladungFristgerecht ⟨2025, 3, 1⟩ 7 = some true := by decide
example : einladungFristgerecht ⟨2025, 3, 1⟩ 6 = some false := by decide

example : funktionsendeAm ⟨2024, 2, 29⟩ = ⟨2028, 2, 29⟩ := by decide
example : funktionsendeAm ⟨2025, 2, 28⟩ = ⟨2029, 2, 28⟩ := by decide
example : imAmt ⟨2025, 3, 1⟩ ⟨2029, 2, 28⟩ false = true := by decide
example : imAmt ⟨2025, 3, 1⟩ ⟨2029, 3, 2⟩ true = false := by decide
-- Wer 2027 nachbestellt wurde, ist 2030 nicht mehr im Amt, wenn neu bestellt ist: es zählt der Beginn der Periode 2025.
example : imAmt ⟨2025, 3, 1⟩ ⟨2030, 1, 1⟩ true = false := by decide

example : beschluss 8 5 3 true false = .angenommen := by decide
example : beschluss 8 3 5 true true = .abgelehnt := by decide
example : umlaufGueltig ⟨2025, 1, 10⟩ 15 true 7 = none := by decide
example : umlaufGueltig ⟨2024, 12, 21⟩ 8 true 7 = some true := by decide
example : einladungFristgerecht ⟨2024, 12, 20⟩ 7 = none := by decide
example : geltungsbeginn = ⟨2018, 4, 20⟩ := by decide
example : fassungParagraph4 = ⟨2024, 12, 21⟩ := by decide
example : pflichtSitzungenErfuellt 3 = false ∧ pflichtSitzungenErfuellt 4 = true ∧ pflichtSitzungenErfuellt 5 = true := by decide
example : imAmt ⟨2025, 3, 1⟩ ⟨2026, 1, 1⟩ true = true := by decide
example : beschluss 14 8 6 true true = .angenommen := by decide
example : umlaufGueltig ⟨2025, 1, 10⟩ 14 true 7 = some true := by decide
example : einladungFristgerecht ⟨2024, 12, 21⟩ 7 = some true := by decide

/-- Satz: Beschlussfähigkeit bleibt bei mehr Anwesenden erhalten (Monotonie bis vierzehn Mitglieder). -/
theorem beschlussfaehig_mehr_bis_vierzehn :
    ∀ a, a < 15 → ∀ b, b < 15 → a ≤ b → ∀ v : Bool,
      beschlussfaehig a v = some true → beschlussfaehig b v = some true := by
  decide

/-- Beispiel zum Satz: sieben von vierzehn sind beschlussfähig, sechs nicht. -/
example : beschlussfaehig 7 true = some true ∧ beschlussfaehig 6 true = some false := by decide

end AustrianLawLean.TirLSRGO.Geschaeftsordnung
