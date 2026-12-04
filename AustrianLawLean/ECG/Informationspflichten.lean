/-!
# Informationspflichten des Diensteanbieters (§§ 3, 5 ECG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ECG § 3 (`NOR40258259`), § 5
(`NOR40025801`).

Zitate:
* **§ 3 Z 2 ECG:** „Diensteanbieter: eine natürliche oder juristische Person oder sonstige
  rechtsfähige Einrichtung, die einen Dienst der Informationsgesellschaft bereitstellt“.
* **§ 3 Z 1 ECG (Auszug):** „Dienst der Informationsgesellschaft: ein in der Regel gegen Entgelt
  elektronisch im Fernabsatz auf individuellen Abruf des Empfängers bereitgestellter Dienst […],
  insbesondere der Online-Vertrieb von Waren und Dienstleistungen, Online-Informationsangebote, die
  Online-Werbung, elektronische Suchmaschinen und Datenabfragemöglichkeiten […]“.
* **§ 5 Abs 1 ECG:** „Ein Diensteanbieter hat den Nutzern ständig zumindest folgende Informationen
  leicht und unmittelbar zugänglich zur Verfügung zu stellen: 1. seinen Namen oder seine Firma; 2. die
  geografische Anschrift, unter der er niedergelassen ist; 3. Angaben, auf Grund deren die Nutzer mit
  ihm rasch und unmittelbar in Verbindung treten können, einschließlich seiner elektronischen
  Postadresse; 4. sofern vorhanden, die Firmenbuchnummer und das Firmenbuchgericht; 5. soweit die
  Tätigkeit einer behördlichen Aufsicht unterliegt, die für ihn zuständige Aufsichtsbehörde; 6. bei
  einem Diensteanbieter, der gewerbe- oder berufsrechtlichen Vorschriften unterliegt, die Kammer, den
  Berufsverband oder eine ähnliche Einrichtung, der er angehört, die Berufsbezeichnung und den
  Mitgliedstaat, in dem diese verliehen worden ist, sowie einen Hinweis auf die anwendbaren
  gewerbe- oder berufsrechtlichen Vorschriften und den Zugang zu diesen; 7. sofern vorhanden, die
  Umsatzsteuer-Identifikationsnummer.“
* **§ 5 Abs 2 ECG:** „Sofern in Diensten der Informationsgesellschaft Preise angeführt werden, sind
  diese so auszuzeichnen, dass sie ein durchschnittlich aufmerksamer Betrachter leicht lesen und
  zuordnen kann. Es muss eindeutig erkennbar sein, ob die Preise einschließlich der Umsatzsteuer sowie
  aller sonstigen Abgaben und Zuschläge ausgezeichnet sind (Bruttopreise) oder nicht. Darüber hinaus
  ist auch anzugeben, ob Versandkosten enthalten sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ECG §5" --gericht Justiz` (2 Treffer):
* **RS0118401** (§ 5 Abs 1 Z 3): „Aus der vom Gesetzgeber gewählten Formulierung „einschließlich seiner
  elektronischen Postadresse“ ist abzuleiten, dass neben dieser mindestens ein anderer individueller
  Kommunikationsweg (arg.: „in Verbindung treten“) angegeben werden muss, worunter etwa Telefon oder
  Telefax fallen.“ Im Modell: `weitererKommunikationsweg` zusätzlich zu `email` (Anwendung des
  Rechtssatzes auf das Modell).
* **RS0129253:** Ob ein Diensteanbieter § 5 Abs 1 ECG erfüllt, ist nach den Umständen des Einzelfalls
  zu prüfen, „ob der Nutzer die zur Identifizierung des Diensteanbieters sowie die zur
  Ermöglichung der Kontaktaufnahme notwendigen Daten ständig, leicht und unmittelbar erlangen kann“.
  Im Modell: Parameter `staendigLeichtUnmittelbar`.

## Befunde

* **Vier Angaben immer, bis zu vier weitere je nach Lage (`geschuldet_ohne_sonderlage`):** Name,
  Anschrift und Kontaktmöglichkeit (Z 1 bis 3; mit E-Mail und, nach RS0118401, einem zweiten
  Kommunikationsweg, also vier Einträge) schuldet jeder Diensteanbieter; Firmenbuchdaten, Aufsichtsbehörde,
  Kammer und UID-Nummer nur, wenn sie vorhanden sind beziehungsweise die Sonderlage besteht.
* **Mehr Sonderlagen, mehr Pflichten (`sonderlage_nie_weniger_geschuldet`):** Ein Anbieter, der
  zusätzlich im Firmenbuch steht, einer Aufsicht oder dem Berufsrecht unterliegt oder eine
  UID-Nummer hat, schuldet nie weniger Angaben.
* **Nur eine E-Mail genügt nicht (`nur_email_genuegt_nicht`):** Mit der Lesart des OGH (RS0118401)
  fehlt der zweite Kommunikationsweg.
* **Preise (`preisauszeichnung_gdw`):** Werden Preise angeführt, müssen sie lesbar und zuordenbar sein,
  Brutto oder Netto erkennbar und die Versandkosten angegeben (§ 5 Abs 2); ohne Preise besteht diese
  Pflicht nicht.

## Nicht modelliert

* Wann ein Dienst „der Informationsgesellschaft“ vorliegt (§ 3 Z 1; hier ist es ein Parameter),
  Verwaltungsstrafe (§ 26 ECG), Informationspflichten bei kommerzieller Kommunikation (§ 6) und bei
  Vertragsabschlüssen (§§ 9 ff), Verhältnis zu § 14 UGB und § 63 GewO, Verhältnis zu § 24 und § 25
  MedienG (siehe `MedienG/Impressum.lean`: die Angaben dürfen gemeinsam zur Verfügung gestellt
  werden), Verantwortlichkeit der Diensteanbieter (§§ 13 ff).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ECG.Informationspflichten

/-- Die Angaben nach § 5 Abs 1 ECG. -/
inductive Angabe where
  /-- Z 1: Name oder Firma. -/
  | namenOderFirma
  /-- Z 2: geografische Anschrift der Niederlassung. -/
  | anschrift
  /-- Z 3: elektronische Postadresse. -/
  | email
  /-- Z 3: weiterer individueller Kommunikationsweg (RS0118401). -/
  | weitererKommunikationsweg
  /-- Z 4: Firmenbuchnummer und Firmenbuchgericht. -/
  | firmenbuch
  /-- Z 5: zuständige Aufsichtsbehörde. -/
  | aufsichtsbehoerde
  /-- Z 6: Kammer, Berufsbezeichnung, Mitgliedstaat, Hinweis auf Vorschriften. -/
  | kammerBerufsrecht
  /-- Z 7: Umsatzsteuer-Identifikationsnummer. -/
  | uid
  deriving DecidableEq, Repr

/-- Die Lage des Diensteanbieters. -/
structure Lage where
  /-- Z 4: im Firmenbuch eingetragen („sofern vorhanden“). -/
  imFirmenbuch : Bool := false
  /-- Z 5: Tätigkeit unterliegt einer behördlichen Aufsicht. -/
  unterAufsicht : Bool := false
  /-- Z 6: Diensteanbieter unterliegt gewerbe- oder berufsrechtlichen Vorschriften. -/
  gewerbeOderBerufsrecht : Bool := false
  /-- Z 7: Umsatzsteuer-Identifikationsnummer vorhanden. -/
  hatUid : Bool := false
  deriving DecidableEq, Repr

/-- Die nach § 5 Abs 1 ECG geschuldeten Angaben: Z 1 bis 3 immer (mit zwei Kommunikationswegen,
    RS0118401), Z 4 bis 7 je nach Lage. -/
def geschuldet (l : Lage) : List Angabe :=
  [.namenOderFirma, .anschrift, .email, .weitererKommunikationsweg] ++
    (if l.imFirmenbuch then [.firmenbuch] else []) ++
    (if l.unterAufsicht then [.aufsichtsbehoerde] else []) ++
    (if l.gewerbeOderBerufsrecht then [.kammerBerufsrecht] else []) ++
    (if l.hatUid then [.uid] else [])

/-- Die Angaben, die geschuldet, aber nicht bereitgestellt sind. -/
def fehlend (l : Lage) (bereit : List Angabe) : List Angabe :=
  (geschuldet l).filter fun a => !bereit.contains a

/-- Ergebnis: § 5 Abs 1 ECG erfüllt, wenn nichts fehlt und die Angaben ständig, leicht und unmittelbar zugänglich sind (Parameter, RS0129253). -/
def erfuellt (l : Lage) (bereit : List Angabe) (staendigLeichtUnmittelbar : Bool) : Bool :=
  (fehlend l bereit).isEmpty && staendigLeichtUnmittelbar

/-- Ohne Firmenbuch, Aufsicht, Berufsrecht und UID schuldet der Diensteanbieter vier Angaben (Z 1 bis 3, wobei Z 3 doppelt zählt, RS0118401). -/
theorem geschuldet_ohne_sonderlage :
    geschuldet {} = [.namenOderFirma, .anschrift, .email, .weitererKommunikationsweg] := by
  decide

/-- Wer in einer Sonderlage ist, schuldet nie weniger: Hat `l'` mindestens die Sonderlagen von `l`,
    ist jede von `l` geschuldete Angabe auch von `l'` geschuldet. -/
theorem sonderlage_nie_weniger_geschuldet (l l' : Lage)
    (h1 : l.imFirmenbuch = true → l'.imFirmenbuch = true)
    (h2 : l.unterAufsicht = true → l'.unterAufsicht = true)
    (h3 : l.gewerbeOderBerufsrecht = true → l'.gewerbeOderBerufsrecht = true)
    (h4 : l.hatUid = true → l'.hatUid = true) :
    ∀ a, a ∈ geschuldet l → a ∈ geschuldet l' := by
  intro a ha
  cases a <;> simp_all [geschuldet]

/-- Die vollständige Kontaktliste einer GmbH mit UID-Nummer, ohne Aufsicht und Berufsrecht. -/
def gmbhAngaben : List Angabe :=
  [.namenOderFirma, .anschrift, .email, .weitererKommunikationsweg, .firmenbuch, .uid]

/-- Eine GmbH im Firmenbuch mit UID-Nummer. -/
def gmbhLage : Lage := { imFirmenbuch := true, hatUid := true }

/-- Nur E-Mail (ohne weiteren Kommunikationsweg) genügt nicht, auch wenn sonst alles da ist. -/
theorem nur_email_genuegt_nicht :
    fehlend gmbhLage (gmbhAngaben.filter (· != .weitererKommunikationsweg))
      = [.weitererKommunikationsweg] ∧
    erfuellt gmbhLage (gmbhAngaben.filter (· != .weitererKommunikationsweg)) true = false := by
  decide

/-- Nicht-Leerheit: Beide Ausgänge der Erfüllung kommen vor; fehlt die „ständige“ Zugänglichkeit,
    ist es nicht erfüllt; die Firmenbuchangabe wird nur geschuldet, wenn es sie gibt. -/
example :
    erfuellt gmbhLage gmbhAngaben true = true ∧
    erfuellt gmbhLage gmbhAngaben false = false ∧
    erfuellt gmbhLage [.namenOderFirma, .anschrift, .email, .weitererKommunikationsweg] true = false ∧
    erfuellt {} [.namenOderFirma, .anschrift, .email, .weitererKommunikationsweg] true = true := by
  decide

/-- Die Preisangaben eines Dienstes (§ 5 Abs 2). -/
structure Preise where
  /-- Es werden Preise angeführt. -/
  angefuehrt : Bool
  /-- Für einen durchschnittlich aufmerksamen Betrachter leicht lesbar und zuordenbar. -/
  leichtLesbarUndZuordenbar : Bool
  /-- Eindeutig erkennbar, ob Bruttopreise (einschließlich Umsatzsteuer und aller Abgaben) oder
      nicht. -/
  bruttoOderNettoErkennbar : Bool
  /-- Angabe, ob Versandkosten enthalten sind. -/
  versandkostenAngegeben : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 2 ECG: die Auszeichnungspflicht gilt nur, sofern Preise angeführt werden. -/
def preisauszeichnungOk (p : Preise) : Bool :=
  !p.angefuehrt || (p.leichtLesbarUndZuordenbar && p.bruttoOderNettoErkennbar && p.versandkostenAngegeben)

/-- Die Auszeichnung ist in Ordnung genau dann, wenn aus „Preise werden angeführt“ die drei
    Anforderungen folgen. -/
theorem preisauszeichnung_gdw (p : Preise) :
    preisauszeichnungOk p = true ↔
      (p.angefuehrt = true → p.leichtLesbarUndZuordenbar = true ∧
        p.bruttoOderNettoErkennbar = true ∧ p.versandkostenAngegeben = true) := by
  cases p with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;> simp [preisauszeichnungOk]

/-- Nicht-Leerheit: ein Webshop ohne Versandkostenangabe verstößt, ein Blog ohne Preise nicht. -/
example :
    preisauszeichnungOk ⟨true, true, true, false⟩ = false ∧
    preisauszeichnungOk ⟨true, true, true, true⟩ = true ∧
    preisauszeichnungOk ⟨false, false, false, false⟩ = true := by
  decide

end AustrianLawLean.ECG.Informationspflichten
