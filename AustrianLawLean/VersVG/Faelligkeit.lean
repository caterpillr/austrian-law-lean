import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Wann der Versicherer zahlen muss (§ 11 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 11 (`NOR12037662`).

Der Versicherer darf den Schaden erst prüfen. Er darf sich damit aber nicht beliebig Zeit lassen:

* **Fertig geprüft oder abgelehnt:** Ab dann ist das Geld fällig.
* **Es dauert?** Zwei Monate nach der Forderung kann man fragen, warum. Antwortet der Versicherer nicht binnen eines Monats, ist das Geld fällig, auch wenn er noch prüft.
* **Ein Monat nach der Schadensmeldung** kann man eine Teilzahlung verlangen, und zwar so viel, wie sicher zusteht.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu § 11 (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH RS0114507** (`ECLI:AT:OGH0002:2000:RS0114507`): Fällig wird der Anspruch »jedenfalls«, »sobald der Versicherer die Leistung ablehnt«.
* **OLG Innsbruck RI0100046** (`ECLI:AT:OLG0819:2017:RI0100046`): Nach drei Monaten tritt die Fälligkeit nicht automatisch ein; man muss fragen. »Ein verfrühter Informationswunsch« genügt nicht.
* **OGH RS0080307** (`ECLI:AT:OGH0002:1990:RS0080307`): Prüft der Versicherer nicht oder nicht sinnvoll, wird das Geld nach »einer angemessenen Frist« fällig. **OGH RS0080338** (`ECLI:AT:OGH0002:1978:RS0080338`): Kann der Kunde Belege ohne eigene Schuld nicht beschaffen, gilt die Prüfung als beendet.
* **OGH RS0080354** (`ECLI:AT:OGH0002:1968:RS0080354`): Eine Teilzahlung setzt voraus, »daß die Leistungspflicht des Versicherers dem Grunde nach feststeht«. **OGH RS0080352** (`ECLI:AT:OGH0002:1978:RS0080352`): Der Betrag muss sicher zustehen.
* **OGH RS0080312** (`ECLI:AT:OGH0002:1994:RS0080312`): Die Teilzahlung kann man formlos verlangen. **OGH RS0078875** (`ECLI:AT:OGH0002:1995:RS0078875`): War sie zu hoch, kann der Versicherer sie nach den allgemeinen Regeln zurückfordern.
* **OGH RS0080341** (`ECLI:AT:OGH0002:1978:RS0080341`): § 11 betrifft nur Geld, »also nicht Rechtsschutzleistungen«.
* **OGH RS0134663** (`ECLI:AT:OGH0002:2024:RS0134663`): »Bedenklich« nach § 15a sind Klauseln, die andere Erhebungen als nach dem Gesetz verlangen oder die Fälligkeit an weitere Voraussetzungen knüpfen. Die ältere Entscheidung **OGH RS0080348** (`ECLI:AT:OGH0002:1978:RS0080348`) ließ solche Klauseln zu; damals nannte § 15a den Abs 1 noch nicht.

**Materialien:** 1553 BlgNR XVIII. GP zu § 11: Die bloße Meldung des Schadens ist noch keine Forderung; ‚den Ersatz seines Schadens‘ zu verlangen genügt, auch ohne Betrag. Der Versicherer darf formlos antworten, muss das aber beweisen. Verzögert der Kunde die Prüfung, verlängert das nur den Monat des Abs 2, nicht die Fristen des Abs 1.

## Befunde

* **Wer nicht fragt, wartet länger** (`versvg_faelligkeit`): Bloßes Zuwarten macht das Geld nicht fällig. Eine Frage vor Ablauf der zwei Monate zählt nicht.
* **Eine Ablehnung hat auch etwas Gutes** (`versvg_faelligkeit`): Man kann sofort klagen.
* **Wer die Prüfung selbst verzögert, wartet länger auf die Teilzahlung** (`versvg_teilzahlung`).
* **Verzugszinsen kann der Vertrag nie ausschließen** (`versvg_faelligkeit_klausel`).

## Auslegung

* **Abs 1 Satz 2, „nach Ablauf zweier Monate“:** Die Frage muss nach dem letzten Tag der zwei Monate kommen. Ist dieser Tag ein Samstag, Sonntag oder Feiertag, sagt nichts, ob sich das Warten bis zum nächsten Werktag verlängert (§ 903 ABGB): Eine Frage bis dahin ist `offen`. Der Monat für die Antwort endet, wenn er auf einen Samstag, Sonntag oder Feiertag fällt, am nächsten Werktag (§ 903 ABGB).
* **Abs 1 Satz 2, Antwort:** Es genügt, dass der Versicherer Gründe nennt. Ob sie stimmen, ist eine andere Frage: Sind keine Erhebungen mehr nötig, ist das Geld schon nach Satz 1 fällig.
* **Abs 2, Monat:** Hier läuft nur Zeit ab, niemand muss etwas tun. Ein freier Tag am Ende verschiebt nichts.
* **Abs 3:** Tage, an denen der Kunde die Prüfung schuldhaft verhindert, werden angehängt.

## Zeitlicher Bereich

Abs 1 Satz 2 gilt seit 1. Jänner 1995, auch für ältere Verträge (§ 191b Abs 1). Eine frühere Frage hatte keine solche Wirkung. Alles andere gilt seit dem 6. April 1959 (`NOR12026425`); für die Zeit davor gibt es kein Ergebnis.

## Nicht modelliert

* Höhe der Verzugszinsen (§ 1333 ABGB, § 456 UGB) und besondere Regeln einzelner Zweige (etwa § 94, § 154).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 VersVG (Fälligkeit der Versicherungsleistung, Nachfrage nach zwei Monaten, Teilzahlung, Klauseln zur Fälligkeit), OGH RS0114507, RS0134663, OLG Innsbruck RI0100046 | `versvg_faelligkeit`, `versvg_teilzahlung`, `versvg_teilzahlung_hoehe`, `versvg_faelligkeit_klausel`

namespace AustrianLawLean.VersVG.Faelligkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Forderung an den Versicherer. -/
structure Forderung where
  /-- Tag, an dem der Kunde Geld verlangt hat. -/
  verlangt : Datum
  /-- Tag, an dem die nötigen Erhebungen beendet waren oder als beendet gelten. -/
  geprueft : Option Datum
  /-- Tag, an dem der Versicherer abgelehnt hat. -/
  abgelehnt : Option Datum
  /-- Tag, an dem der Kunde nach den Gründen der Verzögerung gefragt hat. -/
  gefragt : Option Datum
  /-- Tag, an dem der Versicherer die Gründe genannt hat. -/
  geantwortet : Option Datum
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1 Satz 2:** Ist das Geld am Tag `tag` fällig, weil der Versicherer nicht geantwortet hat?
    * @key p11/abs1/satz2 -/
def faelligNachFrage (f : Forderung) (tag : Datum) (k : Fristkalender) : Wertung :=
  match f.gefragt with
  | none => .nein
  | some g =>
    if Datum.lt g ⟨1995, 1, 1⟩ then .nein
    else
      let ende := g.plusMonate 1
      let rechtzeitig := (f.geantwortet.map (inFrist k ende)).getD .nein
      let zuFrueh := inFristVerschiebungOffen k (f.verlangt.plusMonate 2) g
      zuFrueh.nicht.und ((inFrist k ende tag).nicht.und rechtzeitig.nicht)

/-- **§ 11 Abs 1:** Ist das Geld am Tag `tag` fällig? Vor dem 6. April 1959: kein Ergebnis.
    * @key p11/abs1/satz1
    * @key p11/abs1/satz2 -/
def faellig (f : Forderung) (tag : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt f.verlangt ⟨1959, 4, 6⟩ then none
  else
    let seit (d : Option Datum) : Wertung := Wertung.ofBool ((d.map (Datum.le · tag)).getD false)
    some ((seit f.geprueft).oder ((seit f.abgelehnt).oder (faelligNachFrage f tag k)))

/-- **§ 11 Abs 2, 3:** Kann der Kunde am Tag `tag` eine Teilzahlung verlangen? `gemeldet`: Tag der Schadensmeldung. `selbstVerzoegert`: Tage, an denen er die Prüfung schuldhaft verhindert hat. `nochInPruefung`: Die Erhebungen sind nicht beendet. `demGrundeNach`: Es steht fest, dass der Versicherer zahlen muss. Vor dem 6. April 1959: kein Ergebnis.
    * @key p11/abs2
    * @key p11/abs3 -/
def teilzahlung (gemeldet : Datum) (selbstVerzoegert : Nat) (nochInPruefung : Bool) (demGrundeNach : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt gemeldet ⟨1959, 4, 6⟩ then none
  else some ((Wertung.ofBool (nochInPruefung && Datum.lt (selbstVerzoegert.repeat Datum.folgetag (gemeldet.plusMonate 1)) tag)).und demGrundeNach)

/-- **§ 11 Abs 2:** Wie viel, in Cent: was der Versicherer mindestens zahlen muss, abzüglich früherer Teilzahlungen.
    * @key p11/abs2 -/
def teilzahlungHoehe (mindestens schonGezahlt : Nat) : Nat := mindestens - schonGezahlt

/-- Klauseln im Vertrag. -/
inductive Klausel where
  /-- Beschreibt die nötigen Erhebungen so, wie es dem Gesetz entspricht. -/
  | wieGesetz
  /-- Verlangt mehr, etwa zusätzliche Unterlagen oder ein rechtskräftiges Urteil. -/
  | mehrVerlangt
  /-- Befreit den Versicherer von Verzugszinsen. -/
  | keineVerzugszinsen
  deriving DecidableEq, Repr

/-- **§ 11 Abs 4, § 15a Abs 1 mit OGH RS0134663:** Kann sich der Versicherer am Tag `berufung` auf die Klausel berufen? Vor dem 6. April 1959: kein Ergebnis.
    * @key p11/abs4
    * @key p15a/abs1 -/
def klauselHilft (berufung : Datum) (c : Klausel) : Option Bool :=
  if Datum.lt berufung ⟨1959, 4, 6⟩ then none
  else some (match c with
    | .wieGesetz => true
    | .mehrVerlangt => Datum.lt berufung ⟨1995, 1, 1⟩
    | .keineVerzugszinsen => false)

/-! ## Sätze -/

/-- **Wer am 2. März 2026 Geld verlangt, kann ab dem 5. Mai sicher fragen.** Kommt dann keine Antwort, ist das Geld ab dem 6. Juni fällig. Eine Frage am Samstag, 2. Mai, kommt zu früh; am Sonntag und am Montag danach ist es offen. Endet der Monat für die Antwort an einem Feiertag wie Fronleichnam, 4. Juni, hat der Versicherer einen Tag länger Zeit. -/
theorem versvg_faelligkeit :
    let f : Forderung := ⟨⟨2026, 3, 2⟩, none, none, none, none⟩
    faellig f ⟨2027, 3, 2⟩ = some .nein ∧
    faellig { f with geprueft := some ⟨2026, 4, 1⟩ } ⟨2026, 4, 1⟩ = some .ja ∧
    faellig { f with geprueft := some ⟨2026, 4, 1⟩ } ⟨2026, 3, 31⟩ = some .nein ∧
    faellig { f with abgelehnt := some ⟨2026, 3, 9⟩ } ⟨2026, 3, 9⟩ = some .ja ∧
    faellig { f with gefragt := some ⟨2026, 5, 2⟩ } ⟨2027, 3, 2⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 5, 3⟩ } ⟨2027, 3, 2⟩ = some .offen ∧
    faellig { f with gefragt := some ⟨2026, 5, 4⟩ } ⟨2027, 3, 2⟩ = some .offen ∧
    faellig { f with gefragt := some ⟨2026, 5, 5⟩ } ⟨2026, 6, 5⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 5, 5⟩ } ⟨2026, 6, 6⟩ = some .ja ∧
    faellig ⟨⟨2026, 3, 1⟩, none, none, some ⟨2026, 5, 4⟩, none⟩ ⟨2026, 6, 5⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 5, 5⟩, geantwortet := some ⟨2026, 6, 5⟩ } ⟨2026, 9, 1⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 5, 5⟩, geantwortet := some ⟨2026, 6, 8⟩ } ⟨2026, 9, 1⟩ = some .ja ∧
    faellig ⟨⟨1994, 9, 1⟩, none, none, some ⟨1994, 12, 31⟩, none⟩ ⟨1995, 9, 1⟩ = some .nein ∧
    faellig ⟨⟨1994, 9, 1⟩, none, none, some ⟨1995, 1, 1⟩, none⟩ ⟨1995, 9, 1⟩ = some .ja ∧
    faellig ⟨⟨1959, 4, 6⟩, none, some ⟨1959, 5, 1⟩, none, none⟩ ⟨1959, 5, 1⟩ = some .ja ∧
    faellig ⟨⟨1959, 4, 5⟩, none, some ⟨1959, 5, 1⟩, none, none⟩ ⟨1959, 5, 1⟩ = none := by
  decide +kernel

/-- **Schaden gemeldet am 2. März 2026: Teilzahlung ab dem 3. April.** Hat man die Prüfung zehn Tage selbst verzögert, ab dem 13. April. Steht noch nicht fest, ob der Versicherer überhaupt zahlen muss, gibt es keine. -/
theorem versvg_teilzahlung :
    let g : Datum := ⟨2026, 3, 2⟩
    teilzahlung g 0 true .ja ⟨2026, 4, 2⟩ = some .nein ∧ teilzahlung g 0 true .ja ⟨2026, 4, 3⟩ = some .ja ∧
    teilzahlung g 10 true .ja ⟨2026, 4, 12⟩ = some .nein ∧ teilzahlung g 10 true .ja ⟨2026, 4, 13⟩ = some .ja ∧
    teilzahlung g 0 true .offen ⟨2026, 4, 3⟩ = some .offen ∧ teilzahlung g 0 true .nein ⟨2026, 4, 3⟩ = some .nein ∧
    teilzahlung g 0 false .ja ⟨2026, 4, 3⟩ = some .nein ∧
    teilzahlung ⟨1959, 4, 6⟩ 0 true .ja ⟨1959, 5, 7⟩ = some .ja ∧ teilzahlung ⟨1959, 4, 5⟩ 0 true .ja ⟨1959, 5, 7⟩ = none := by
  decide

/-- **Frühere Teilzahlungen werden abgezogen.** -/
theorem versvg_teilzahlung_hoehe :
    teilzahlungHoehe 800000 0 = 800000 ∧ teilzahlungHoehe 800000 300000 = 500000 ∧ teilzahlungHoehe 800000 900000 = 0 := by decide

/-- **Der Vertrag darf die Zahlung nicht hinausschieben,** seit 1995. Verzugszinsen konnte er schon vorher nicht ausschließen. -/
theorem versvg_faelligkeit_klausel :
    klauselHilft ⟨2026, 1, 1⟩ .wieGesetz = some true ∧ klauselHilft ⟨2026, 1, 1⟩ .mehrVerlangt = some false ∧
    klauselHilft ⟨1995, 1, 1⟩ .mehrVerlangt = some false ∧ klauselHilft ⟨1994, 12, 31⟩ .mehrVerlangt = some true ∧
    klauselHilft ⟨1994, 12, 31⟩ .keineVerzugszinsen = some false ∧ klauselHilft ⟨1959, 4, 6⟩ .wieGesetz = some true ∧
    klauselHilft ⟨1959, 4, 5⟩ .keineVerzugszinsen = none := by decide

end AustrianLawLean.VersVG.Faelligkeit
