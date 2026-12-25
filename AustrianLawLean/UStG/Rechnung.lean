import AustrianLawLean.Grundlagen.MaterielleFrist
/-!
# Rechnung (§ 11 UStG 1994)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (die Fassung vom 1. Juni 2027 hat dieselben
Beträge). UStG 1994 (Gesetzesnummer `10004873`) § 11 (`NOR40273699`). Für die Ausschlüsse der vereinfachten Rechnung am 22. Dezember
2026 abgefragt: Anhang (Binnenmarkt, Gesetzesnummer 10004929) Art. 11 (`NOR40240455`) und Art. 25 (`NOR40246183`).

Geltungsbeginn: Die Grenze von 400 Euro gilt seit 1. März 2014, der Ausschluss für das übrige Gemeinschaftsgebiet in
Abs 6 seit 1. Jänner 2013, Abs 1 Z 2a seit 1. Juli 2021 (RIS-Fassungen zu den Tagen davor und danach verglichen am
23. Dezember 2026). Die Antworten gelten für Umsätze ab dem 1. Juli 2021; davor ist nicht modelliert.

Zitate:
* **§ 11 Abs 1 Z 1 UStG (Auszug):** „Führt der Unternehmer Umsätze im Sinne des § 1 Abs. 1 Z 1 aus, ist
  er berechtigt, Rechnungen auszustellen. Führt er die Umsätze an einen anderen Unternehmer für dessen
  Unternehmen oder an eine juristische Person, soweit sie nicht Unternehmer ist, aus, ist er
  verpflichtet, Rechnungen auszustellen.“ „Der Unternehmer hat seiner Verpflichtung zur
  Rechnungsausstellung innerhalb von sechs Monaten nach Ausführung des Umsatzes nachzukommen.“
* **§ 11 Abs 1 Z 3 UStG:** „Rechnungen müssen – soweit in den nachfolgenden Absätzen nichts anderes
  bestimmt ist – die folgenden Angaben enthalten: a) den Namen und die Anschrift des liefernden oder
  leistenden Unternehmers; b) den Namen und die Anschrift des Abnehmers der Lieferung oder des
  Empfängers der sonstigen Leistung. Bei Rechnungen, deren Gesamtbetrag 10 000 Euro übersteigt, ist
  weiters die dem Leistungsempfänger vom Finanzamt erteilte Umsatzsteuer-Identifikationsnummer
  anzugeben, wenn der leistende Unternehmer im Inland einen Wohnsitz (Sitz), seinen gewöhnlichen
  Aufenthalt oder eine Betriebsstätte hat und der Umsatz an einen anderen Unternehmer für dessen
  Unternehmen ausgeführt wird; c) die Menge und die handelsübliche Bezeichnung der gelieferten
  Gegenstände oder die Art und den Umfang der sonstigen Leistung; d) den Tag der Lieferung oder der
  sonstigen Leistung oder den Zeitraum, über den sich die sonstige Leistung erstreckt. […] e) das
  Entgelt für die Lieferung oder sonstige Leistung (§ 4) und den anzuwendenden Steuersatz, im Falle
  einer Steuerbefreiung einen Hinweis, dass für diese Lieferung oder sonstige Leistung eine
  Steuerbefreiung gilt; f) den auf das Entgelt (lit. e) entfallenden Steuerbetrag. […] g) das
  Ausstellungsdatum; h) eine fortlaufende Nummer mit einer oder mehreren Zahlenreihen, die zur
  Identifizierung der Rechnung einmalig vergeben wird; i) soweit der Unternehmer im Inland Lieferungen
  oder sonstige Leistungen erbringt, für die das Recht auf Vorsteuerabzug besteht, die dem Unternehmer
  vom Finanzamt erteilte Umsatzsteuer-Identifikationsnummer.“
* **§ 11 Abs 1a Satz 1 UStG:** „Führt der Unternehmer Lieferungen oder sonstige Leistungen aus, für die
  der Leistungsempfänger nach § 19 Abs. 1 zweiter Satz, Abs. 1a, Abs. 1b, Abs. 1c, Abs. 1d oder Abs. 1e
  die Steuer schuldet, hat er in den Rechnungen die Umsatzsteuer-Identifikationsnummer des
  Leistungsempfängers anzugeben und auf die Steuerschuldnerschaft des Leistungsempfängers
  hinzuweisen.“ Satz 2: „Die Vorschrift über den gesonderten Steuerausweis in einer Rechnung ist nicht
  anzuwenden.“
* **§ 11 Abs 2 UStG (Auszug):** „Als Rechnung im Sinne des Abs. 1 und Abs. 1a gilt jede Urkunde, mit der
  ein Unternehmer über eine Lieferung oder sonstige Leistung abrechnet, gleichgültig, wie diese Urkunde
  im Geschäftsverkehr bezeichnet wird.“ „Stellt der Unternehmer Rechnungen gemäß Abs. 1 und Abs. 1a aus,
  so hat er eine Durchschrift oder Abschrift anzufertigen und sieben Jahre aufzubewahren;“
* **§ 11 Abs 6 UStG (Kleinbetragsrechnung):** „Bei Rechnungen, deren Gesamtbetrag 400 Euro nicht
  übersteigt oder die von einem Unternehmer ausgestellt werden, der die Steuerbefreiung in § 6 Abs. 1
  Z 27 in Anspruch nimmt, genügen neben dem Ausstellungsdatum folgende Angaben: 1. Der Name und die
  Anschrift des liefernden oder leistenden Unternehmers; 2. die Menge und die handelsübliche
  Bezeichnung der gelieferten Gegenstände oder die Art und der Umfang der sonstigen Leistung; 3. der Tag
  der Lieferung oder sonstigen Leistung oder der Zeitraum, über den sich die Leistung erstreckt; 4. das
  Entgelt und der Steuerbetrag für die Lieferung oder sonstige Leistung in einer Summe und 5. der
  Steuersatz.“ „Besteht nach Abs. 1 eine Verpflichtung zur Rechnungsausstellung für im übrigen
  Gemeinschaftsgebiet ausgeführte Lieferungen und sonstige Leistungen, ist eine vereinfachte
  Rechnungsausstellung ausgeschlossen.“ „Das gilt auch in den Fällen des § 19 Abs. 1 zweiter Satz und
  des § 19 Abs. 1c, wenn sich die Rechnungsausstellung nach den Vorschriften dieses Bundesgesetzes
  richtet.“
* **§ 11 Abs 1a Satz 3 UStG:** „Dies gilt auch, wenn der Unternehmer Lieferungen oder sonstige Leistungen
  im übrigen Gemeinschaftsgebiet ausführt, für die eine Verpflichtung zur Rechnungsausstellung nach Abs. 1
  besteht.“
* **§ 11 Abs 1 Z 2a UStG (Einfuhr-Versandhandel nach § 3 Abs 8a), letzter Satz:** „In diesen Fällen kommt
  Abs. 6 nicht zur Anwendung.“
* **Art 11 Abs 2 Satz 1 und Abs 5 Anhang (Binnenmarkt):** „Wird in Rechnungen über steuerfreie Lieferungen
  im Sinne des Art. 7 abgerechnet, so sind die Umsatzsteuer-Identifikationsnummer des Unternehmers und die
  des Leistungsempfängers anzugeben.“ „§ 11 Abs. 6 gilt nicht für Rechnungen über innergemeinschaftliche
  Lieferungen, Rechnungen gemäß Abs. 1 Z 4 und für Rechnungen gemäß Art. 25 Abs. 4.“
* **Art 25 Abs 4 Anhang (Binnenmarkt), Dreiecksgeschäft, Auszug:** „Sind für die Rechnungsausstellung die
  Vorschriften dieses Bundesgesetzes maßgebend, muss die Rechnung zusätzlich folgende Angaben enthalten:“
  „einen ausdrücklichen Hinweis auf das Vorliegen eines innergemeinschaftlichen Dreiecksgeschäftes und die
  Steuerschuldnerschaft des Abnehmers“, „die Umsatzsteuer-Identifikationsnummer des Abnehmers“.
* **§ 11 Abs 12 Satz 1 UStG:** „Hat der Unternehmer in einer Rechnung für eine Lieferung oder sonstige
  Leistung an einen Unternehmer einen Steuerbetrag gesondert ausgewiesen, den er nach diesem
  Bundesgesetz für den Umsatz nicht schuldet, so schuldet er diesen Betrag auf Grund der Rechnung,
  ausgenommen er berichtigt die Rechnung gegenüber dem Abnehmer der Lieferung oder dem Empfänger der
  sonstigen Leistung entsprechend.“
* **§ 11 Abs 14 UStG:** „Wer in einer Rechnung einen Steuerbetrag gesondert ausweist, obwohl er eine
  Lieferung oder sonstige Leistung nicht ausführt oder nicht Unternehmer ist, schuldet diesen Betrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **UStR 2000 Rz 1625** (BMF-Findok, Fassung 23 ab 25. 11. 2026, GZ 2026-0.986.140; Abschnitt 11.6, Kapitelfassung ab 9. 12. 2024; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/ustr-2000/rz-1625`; Quelle: Bundesministerium für Finanzen, Findok): „Die Regelung über die Ausstellung einer Kleinbetragsrechnung (§ 11 Abs. 6 UStG 1994) kommt nicht zur Anwendung bei innergemeinschaftlichen Lieferungen, Lieferungen, die gemäß Art. 3 Abs. 3 UStG 1994 im Inland ausgeführt werden (Versandhandel), Dreiecksgeschäften“. Und: „Es bleibt dem Unternehmer unbenommen, auch bei Rechnungen, deren Gesamtbetrag 400 (bis 28.2.2014: 150) Euro nicht übersteigt, Entgelt und Steuerbetrag gesondert auszuweisen.“ Verhältnis zum modellierten Gesetz (§ 11 Abs 6 UStG 1994, `NOR40273699`; Wortlaut mit `--datum 2024-12-09` abgefragt, gleich dem heutigen): **deckt** die Grenze von 400 Euro (`grenze_400`) und den Ausschluss bei Übergang der Steuerschuld nach § 19 Abs 1 zweiter Satz und Abs 1c, den der letzte Satz des Abs 6 anordnet („Das gilt auch in den Fällen des § 19 Abs. 1 zweiter Satz und des § 19 Abs. 1c, wenn sich die Rechnungsausstellung nach den Vorschriften dieses Bundesgesetzes richtet.“). Sie **ergänzt** die Ausschlüsse für innergemeinschaftliche Lieferungen, Versandhandel und Dreiecksgeschäfte, die im Wortlaut des Abs 6 nicht genannt sind. Das Modell schließt die Kleinbetragsrechnung bei Reverse Charge im übrigen Gemeinschaftsgebiet (`kein_klein_bei_reverse_charge_eu`) und in den Fällen von `Umstaende.sonderfall` aus und lässt sie bei Reverse Charge im Inland zu (`reverse_charge_auch_klein`); den Ausschluss nach § 19 Abs 1 zweiter Satz und Abs 1c bildet es über `Umstaende.sonderfall` ab. Die in der Richtlinie zusätzlich genannten Fälle ordnet für innergemeinschaftliche Lieferungen und Dreiecksgeschäfte Art 11 Abs 5 Anhang an, für den Versandhandel gilt dort die Grenze auf Rechnungen nach Art 11 Abs 1 Z 4.

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §11" --gericht Vwgh` (192 Treffer, die ersten zehn gesehen).
Zu den Ausschlüssen: `ris.py judikatur "UStG 1994 §11 Abs6" --gericht Vwgh --text` am 22. Dezember 2026
(ein Rechtssatz, eine Vorlage an den EuGH zum falschen Steuersatz; zu den Ausschlüssen sagt er nichts).
* VwGH 11.6.2026, Ra 2026/13/0071, ECLI:AT:VWGH:2026:RA2026130071.L02: »Der Liefer- oder
  Leistungszeitraum stellt ein Rechnungsmerkmal dar, dessen Fehlen eine formal mangelhafte Rechnung
  begründet (vgl. EuGH 15.9.2016, C-516/14, Barlis 06, Rn 30 ff).« Im Modell fehlt dann `leistungsdatum`
  (`Mangel.leistungsdatumFehlt`).
* VwGH 22.4.2026, Ra 2023/15/0099, ECLI:AT:VWGH:2026:RA2023150099.L02 (zu § 11 Abs 12): Zu Unrecht
  ausgewiesene Steuer wird nach § 11 Abs 12 geschuldet und berechtigt nicht zum Vorsteuerabzug.

## Befunde

* **Kleinbetragsrechnung (`klein_ohne_uid_genuegt`):** Eine Rechnung über 300 Euro braucht weder
  Nummer, Empfänger noch Umsatzsteuer-Identifikationsnummer: Es genügen Name und Anschrift des
  Leistenden, Leistung, Leistungsdatum, Betrag samt Steuer in einer Summe, Steuersatz und
  Ausstellungsdatum. Die Grenze liegt bei 400 Euro einschließlich (`grenze_400`).
* **Jede vollständige Rechnung genügt auch der vereinfachten Form (`voll_genuegt_klein`).**
* **Über 400 Euro an einen Unternehmer** braucht es Empfänger, Nummer, getrennt Entgelt, Satz und
  Steuerbetrag, und die UID des Leistenden, wenn dieser im Inland Leistungen mit Recht auf
  Vorsteuerabzug erbringt (lit i); die UID des Empfängers erst über 10 000 Euro (`uid_empfaenger_ab_10000`).
* **Reverse Charge (§ 11 Abs 1a):** Die Rechnung nennt die UID des Empfängers und weist auf die
  Steuerschuldnerschaft hin, **ohne** Steuerbetrag (`reverse_charge_ohne_steuerausweis`). Das gilt
  nach der Lesart des Modells auch unter 400 Euro (`reverse_charge_auch_klein`): Abs 6 nennt Abs 1a
  nicht als Ausnahme, und Abs 1a schreibt UID und Hinweis ohne Betragsgrenze vor.
* **Eine Kleinbetragsrechnung gibt es nicht für Leistungen im übrigen Gemeinschaftsgebiet mit
  Steuerschuld des Empfängers (`kein_klein_bei_reverse_charge_eu`).**
* **Auch sonst nicht bei jedem kleinen Betrag (`sonderfall_schliesst_klein_aus`):** bei den Leistungen
  nach § 19 Abs 1 zweiter Satz und Abs 1c, bei innergemeinschaftlichen Lieferungen, beim
  innergemeinschaftlichen Versandhandel nach Art 11 Abs 1 Z 4, bei Dreiecksgeschäften und beim
  Einfuhr-Versandhandel nach Abs 1 Z 2a lit b (bei lit a nur nach der Lesart, dass der Schlussteil auch sie
  erfasst). Dort gelten auch bei 100 Euro die vollen Pflichtangaben (`sonderfall_volle_rechnung`).
  Bauleistungen eines inländischen Unternehmers nach § 19 Abs 1a gehören nicht dazu
  (`reverse_charge_auch_klein`); hat der Leistende im Inland weder Unternehmen noch beteiligte
  Betriebsstätte, kann zugleich § 19 Abs 1 zweiter Satz mit seinem Ausschluss vorliegen.
* **Ohne Steuerbetrag (`ohne_steuerbetrag`):** Bei der innergemeinschaftlichen Lieferung (steuerfrei)
  und beim Dreiecksgeschäft (Steuerschuld des Abnehmers, Art 25 Abs 5) verlangt das Modell keinen
  Steuerbetrag (Lesart).

**Annahmen:** Die Rechnung richtet sich nach diesem Bundesgesetz (§ 11 Abs 6 letzter Satz und Art 25
Abs 4 knüpfen daran an; nach § 11 Abs 1a Satz 4 besteht in den Fällen des § 19 Abs 1 zweiter Satz und
Abs 1c keine Pflicht nach Abs 1 für Unternehmer aus dem übrigen Gemeinschaftsgebiet, das prüft das Modell
nicht). Welcher Sonderfall vorliegt, ist Eingabe (`Umstaende.sonderfall`), auch ob seine Voraussetzungen
(etwa die der Steuerfreiheit) erfüllt sind. Die
Angabe ist Pflicht; `Umstaende.widerspruechlich` nennt die Verbindungen, die einander ausschließen. **Lesart:** Beim Dreiecksgeschäft ordnet der Text die
Angaben „zusätzlich“ an und sagt zum Steuerbetrag nichts; das Modell verlangt ihn nicht und verbietet ihn
nicht. Die Angaben der Rechnung sind Wahrheitswerte (vorhanden oder nicht); ob die Angabe
inhaltlich ausreicht (§ 11 Abs 3: jede Bezeichnung, die eine eindeutige Feststellung ermöglicht),
ist nicht geprüft. Gesamtbetrag in Cent einschließlich Umsatzsteuer.

## Nicht modelliert

* Fremdwährung (Abs 1 Z 3 lit f), Schlüsselzahlen (Abs 4), Trennung nach Steuersätzen (Abs 5),
  Anzahlungen und Endrechnungen (Abs 1 Z 4), Gutschriften (Abs 7 und 8), Fahrausweise (Abs 9 bis 11),
  elektronische Rechnung und ihre Echtheit (Abs 2), Berichtigung einer Rechnung und ihre Wirkung auf
  den Vorsteuerabzug, Fristen für die Rechnungsausstellung im Gemeinschaftsgebiet, die Voraussetzungen des
  Einfuhr-Versandhandels (Abs 1 Z 2a lit a und b), Verordnungsermächtigung (Abs 15).
* Aus dem Binnenmarkt-Anhang: der eigene Hinweis auf das Dreiecksgeschäft (Art 25 Abs 4; geprüft ist nur
  der Hinweis auf die Steuerschuldnerschaft), neue Fahrzeuge (Art 11 Abs 3, Art 1 Abs 7, Art 2), die
  übrigen Pflichten und Fristen des Art 11.
* Steuerfreie Umsätze außerhalb der innergemeinschaftlichen Lieferung: Das Modell verlangt dort weiter
  einen Steuerbetrag.
* Die Steuerschuld auf Grund der Rechnung (Abs 12, Abs 14) steht nur als Rechenfunktion
  (`schuldetAufGrundRechnung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 UStG 1994, VwGH Ra 2026/13/0071 | `voll_genuegt_klein`, `klein_ohne_uid_genuegt`, `grenze_400`, `uid_empfaenger_ab_10000`, `reverse_charge_ohne_steuerausweis`, `leistungsdatum_pflicht`

namespace AustrianLawLean.UStG.Rechnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## Die Rechnung und ihr Umfeld -/

/-- Die Grenze der Kleinbetragsrechnung in Cent: 400 Euro (§ 11 Abs 6). -/
def kleinGrenze : Nat := 40000

/-- Die Grenze für die UID des Leistungsempfängers in Cent: 10 000 Euro (§ 11 Abs 1 Z 3 lit b). -/
def uidGrenze : Nat := 1000000

/-- Der Inhalt einer Rechnung: welche Angaben vorhanden sind (§ 11 Abs 1 Z 3 lit a bis i). -/
structure Rechnung where
  /-- Gesamtbetrag einschließlich Umsatzsteuer, in Cent. -/
  gesamtbetrag : Nat
  /-- lit a: Name und Anschrift des leistenden Unternehmers. -/
  leistender : Bool := true
  /-- lit b: Name und Anschrift des Abnehmers oder Empfängers. -/
  empfaenger : Bool := true
  /-- lit b Satz 2: UID des Leistungsempfängers. -/
  uidEmpfaenger : Bool := false
  /-- lit c: Menge und Bezeichnung, bzw. Art und Umfang der Leistung. -/
  leistungsbeschreibung : Bool := true
  /-- lit d: Tag der Lieferung oder Leistung oder der Leistungszeitraum. -/
  leistungsdatum : Bool := true
  /-- lit e: Entgelt (netto). -/
  entgelt : Bool := true
  /-- lit e: Steuersatz oder Hinweis auf die Steuerbefreiung. -/
  steuersatz : Bool := true
  /-- lit f: Steuerbetrag. -/
  steuerbetrag : Bool := true
  /-- lit g: Ausstellungsdatum. -/
  ausstellungsdatum : Bool := true
  /-- lit h: fortlaufende Nummer. -/
  nummer : Bool := true
  /-- lit i: UID des leistenden Unternehmers. -/
  uidLeistender : Bool := false
  /-- Hinweis auf die Steuerschuldnerschaft des Leistungsempfängers (Abs 1a). -/
  hinweisSteuerschuldnerschaft : Bool := false
  deriving DecidableEq, Repr

/-- Umsätze, für die das Gesetz die vereinfachte Rechnung unabhängig vom Betrag ausschließt
    (neben den Leistungen im übrigen Gemeinschaftsgebiet, `Umstaende.reverseChargeEu`). -/
inductive Sonderfall where
  /-- Keiner der folgenden Fälle. -/
  | keiner
  /-- Sonstige Leistung oder Werklieferung nach § 19 Abs 1 zweiter Satz (Abs 6 letzter Satz). -/
  | paragraf19Abs1Satz2
  /-- Lieferung von Gas, Elektrizität, Wärme oder Kälte nach § 19 Abs 1c (Abs 6 letzter Satz). -/
  | paragraf19Abs1c
  /-- Steuerfreie innergemeinschaftliche Lieferung (Art 11 Abs 2 und 5 Anhang), auch eines neuen Fahrzeugs
      an einen in Art 1 Abs 2 Z 2 genannten Erwerber. Der Befreiungshinweis steht im Feld `steuersatz`. -/
  | innergemeinschaftlicheLieferung
  /-- Innergemeinschaftliche Lieferung eines neuen Fahrzeugs an einen Erwerber, der nicht in Art 1 Abs 2 Z 2
      genannt ist (Art 11 Abs 2 Satz 2, Abs 3 und 5 Anhang); an andere gilt `innergemeinschaftlicheLieferung`. -/
  | neuesFahrzeug
  /-- Innergemeinschaftlicher Versandhandel nach Art 11 Abs 1 Z 4 Anhang (Art 11 Abs 5). -/
  | versandhandel
  /-- Dreiecksgeschäft: Rechnung des Erwerbers nach Art 25 Abs 4 Anhang (Art 11 Abs 5). -/
  | dreiecksgeschaeft
  /-- Einfuhr-Versandhandel nach § 11 Abs 1 Z 2a lit a (Sonderregelung § 25b im Inland). Ob der Schlussteil
      „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ auch lit a erfasst, sagt der Wortlaut nicht: Die
      Lesart ist ein Pflichtargument ohne Voreinstellung (offen geführt in `UStG.RechnungUndTarif`,
      `Kontext.schlussteilAuchLitA`). -/
  | einfuhrVersandhandelLitA (schlussteilAuchLitA : Bool)
  /-- Einfuhr-Versandhandel nach § 11 Abs 1 Z 2a lit b. -/
  | einfuhrVersandhandelLitB
  deriving DecidableEq, Repr

/-- Ob der Sonderfall § 11 Abs 6 ausschließt (bei Z 2a lit a nach der angegebenen Lesart). -/
def Sonderfall.schliesstAus : Sonderfall → Bool
  | .keiner => false
  | .einfuhrVersandhandelLitA auch => auch
  | _ => true

/-- Die Umstände des Umsatzes, von denen die Pflichtangaben abhängen. -/
structure Umstaende where
  /-- lit b: Der leistende Unternehmer hat im Inland Wohnsitz, Sitz, gewöhnlichen Aufenthalt oder
      eine Betriebsstätte. -/
  leistenderInland : Bool := true
  /-- lit b: Der Umsatz geht an einen anderen Unternehmer für dessen Unternehmen. -/
  anUnternehmer : Bool := false
  /-- lit i: Der leistende Unternehmer erbringt im Inland Lieferungen oder sonstige Leistungen, für
      die das Recht auf Vorsteuerabzug besteht (steuerpflichtige oder echt befreite Ausgangsumsätze);
      es geht um sein eigenes Recht, nicht um das des Empfängers. -/
  vorsteuerabzugsrecht : Bool := false
  /-- Abs 6: Der Unternehmer nimmt die Steuerbefreiung des § 6 Abs 1 Z 27 in Anspruch
      (Kleinunternehmer). -/
  kleinunternehmer : Bool := false
  /-- Abs 1a: Der Leistungsempfänger schuldet die Steuer (§ 19 Abs 1 zweiter Satz, 1a bis 1e). -/
  reverseCharge : Bool := false
  /-- Abs 6 letzter Satz: Leistung im übrigen Gemeinschaftsgebiet mit Steuerschuld des Empfängers;
      die vereinfachte Rechnung ist ausgeschlossen. -/
  reverseChargeEu : Bool := false
  /-- Ein Fall, für den das Gesetz die vereinfachte Rechnung ausschließt. Ohne Voreinstellung: »keiner« ist eine
      Angabe zum Sachverhalt. -/
  sonderfall : Sonderfall
  deriving DecidableEq, Repr

/-- Angaben, die einander ausschließen: Reverse Charge im übrigen Gemeinschaftsgebiet zusammen mit einem
    Sonderfall; Steuerschuld des Empfängers nach § 19 zusammen mit einem Sonderfall außerhalb des § 19 (innergemeinschaftliche
    Lieferung, neues Fahrzeug, Versandhandel, Dreiecksgeschäft, Einfuhr-Versandhandel). `reverseCharge` und
    `reverseChargeEu` zugleich sind kein Widerspruch. `UStG.Vorsteuer.abzug` gibt dafür kein Ergebnis. -/
def Umstaende.widerspruechlich (u : Umstaende) : Bool :=
  (u.reverseChargeEu && !decide (u.sonderfall = .keiner)) ||
  (u.reverseCharge && !(decide (u.sonderfall = .keiner) || decide (u.sonderfall = .paragraf19Abs1Satz2) ||
    decide (u.sonderfall = .paragraf19Abs1c)))

/-- Was an einer Rechnung fehlt oder falsch ist. -/
inductive Mangel where
  | leistenderFehlt
  | empfaengerFehlt
  | uidEmpfaengerFehlt
  | leistungsbeschreibungFehlt
  /-- Der Leistungszeitpunkt oder -zeitraum fehlt (lit d; VwGH Ra 2026/13/0071). -/
  | leistungsdatumFehlt
  | entgeltFehlt
  | steuersatzFehlt
  | steuerbetragFehlt
  | ausstellungsdatumFehlt
  | nummerFehlt
  | uidLeistenderFehlt
  /-- Abs 1a: Hinweis auf die Steuerschuldnerschaft fehlt. -/
  | hinweisSteuerschuldnerschaftFehlt
  /-- Abs 1a Satz 2: Die Steuer darf bei Reverse Charge nicht gesondert ausgewiesen sein. -/
  | steuerAusgewiesenTrotzReverseCharge
  deriving DecidableEq, Repr

/-- Liste der Mängel nach dem Muster: wenn Bedingung, dann Mangel, in der Reihenfolge des Gesetzes. -/
def wenn (b : Bool) (m : Mangel) : List Mangel := if b then [m] else []

/-- § 11 Abs 6: Ob die vereinfachte Rechnung genügt: Gesamtbetrag höchstens 400 Euro oder
    Kleinunternehmer, und kein Fall des Ausschlusses (Abs 6 letzter Satz: Leistung im übrigen
    Gemeinschaftsgebiet mit Steuerschuld des Empfängers, § 19 Abs 1 zweiter Satz und Abs 1c; § 11
    Abs 1 Z 2a; Art 11 Abs 5 Anhang). Die Pflichten des Abs 1a bleiben davon unberührt
    (`mangelReverseCharge`). -/
def kleinbetrag (u : Umstaende) (r : Rechnung) : Bool :=
  (decide (r.gesamtbetrag ≤ kleinGrenze) || u.kleinunternehmer) && !u.reverseChargeEu &&
    !u.sonderfall.schliesstAus

/-- § 11 Abs 1a Satz 1: Steuerschuld des Empfängers im Inland (Reverse Charge, auch als Sonderfall nach § 19
    Abs 1 zweiter Satz oder Abs 1c angegeben). -/
def schuldetInland (u : Umstaende) : Bool :=
  u.reverseCharge || decide (u.sonderfall = .paragraf19Abs1Satz2) ||
    decide (u.sonderfall = .paragraf19Abs1c)

/-- § 11 Abs 1a Satz 1 bis 3: Ob die Rechnung wie bei Steuerschuld des Empfängers auszustellen ist (UID
    des Empfängers, Hinweis, kein gesonderter Steuerausweis): Reverse Charge, Leistung im übrigen
    Gemeinschaftsgebiet mit Rechnungspflicht (Satz 3), § 19 Abs 1 zweiter Satz und Abs 1c. -/
def schuldetEmpfaenger (u : Umstaende) : Bool :=
  schuldetInland u || u.reverseChargeEu

/-- Art 11 Abs 2 und Art 25 Abs 4 Anhang: innergemeinschaftliche Lieferung (ohne neue Fahrzeuge) und
    Dreiecksgeschäft, bei denen die Rechnung beide Umsatzsteuer-Identifikationsnummern nennt. -/
def binnenmarktMitUid (u : Umstaende) : Bool :=
  decide (u.sonderfall = .innergemeinschaftlicheLieferung) ||
    decide (u.sonderfall = .dreiecksgeschaeft)

/-- Innergemeinschaftliche Lieferungen (auch neue Fahrzeuge) und Dreiecksgeschäfte, bei denen das Modell
    keinen Steuerbetrag verlangt. Ob ein dennoch ausgewiesener Betrag geschuldet wird (§ 11 Abs 12), prüft
    es nicht als Mangel. -/
def binnenmarktOhneSteuer (u : Umstaende) : Bool :=
  binnenmarktMitUid u || decide (u.sonderfall = .neuesFahrzeug)

/-- § 11 Abs 1 Z 3 und Abs 1a, Art 11 Abs 2 und Art 25 Abs 4 Anhang: Mängel einer Rechnung nach den vollen
    Pflichtangaben. -/
def mangelVoll (u : Umstaende) (r : Rechnung) : List Mangel :=
  wenn (!r.leistender) .leistenderFehlt ++
  wenn (!r.empfaenger) .empfaengerFehlt ++
  wenn (((decide (uidGrenze < r.gesamtbetrag) && u.leistenderInland && u.anUnternehmer) ||
      schuldetEmpfaenger u || binnenmarktMitUid u) && !r.uidEmpfaenger)
    .uidEmpfaengerFehlt ++
  wenn (!r.leistungsbeschreibung) .leistungsbeschreibungFehlt ++
  wenn (!r.leistungsdatum) .leistungsdatumFehlt ++
  wenn (!r.entgelt) .entgeltFehlt ++
  wenn (!r.steuersatz) .steuersatzFehlt ++
  wenn (!schuldetEmpfaenger u && !binnenmarktOhneSteuer u && !r.steuerbetrag) .steuerbetragFehlt ++
  wenn (!r.ausstellungsdatum) .ausstellungsdatumFehlt ++
  wenn (!r.nummer) .nummerFehlt ++
  wenn ((u.vorsteuerabzugsrecht || binnenmarktMitUid u) && !r.uidLeistender) .uidLeistenderFehlt ++
  wenn ((schuldetEmpfaenger u || decide (u.sonderfall = .dreiecksgeschaeft)) &&
    !r.hinweisSteuerschuldnerschaft) .hinweisSteuerschuldnerschaftFehlt ++
  wenn (schuldetEmpfaenger u && r.steuerbetrag) .steuerAusgewiesenTrotzReverseCharge

/-- § 11 Abs 1a: Mängel, die bei Reverse Charge zusätzlich zur Kleinbetragsrechnung gelten (UID des
    Empfängers, Hinweis auf die Steuerschuldnerschaft, kein Steuerausweis). Lesart des Modells: Abs 6
    nimmt Abs 1a nicht aus, Abs 1a kennt keine Betragsgrenze. -/
def mangelReverseCharge (u : Umstaende) (r : Rechnung) : List Mangel :=
  wenn (u.reverseCharge && !r.uidEmpfaenger) .uidEmpfaengerFehlt ++
  wenn (u.reverseCharge && !r.hinweisSteuerschuldnerschaft) .hinweisSteuerschuldnerschaftFehlt ++
  wenn (u.reverseCharge && r.steuerbetrag) .steuerAusgewiesenTrotzReverseCharge

/-- § 11 Abs 6: Mängel einer Kleinbetragsrechnung: neben dem Ausstellungsdatum Name und Anschrift
    des Leistenden, Leistung, Leistungsdatum, Betrag samt Steuer in einer Summe (hier: `entgelt`) und
    Steuersatz. -/
def mangelKlein (r : Rechnung) : List Mangel :=
  wenn (!r.leistender) .leistenderFehlt ++
  wenn (!r.leistungsbeschreibung) .leistungsbeschreibungFehlt ++
  wenn (!r.leistungsdatum) .leistungsdatumFehlt ++
  wenn (!r.entgelt) .entgeltFehlt ++
  wenn (!r.steuersatz) .steuersatzFehlt ++
  wenn (!r.ausstellungsdatum) .ausstellungsdatumFehlt

/-- Die Mängel der Rechnung: bei Kleinbetrag nach Abs 6 (und den Pflichten des Abs 1a bei Reverse
    Charge), sonst nach Abs 1 Z 3 und Abs 1a. -/
def mangel (u : Umstaende) (r : Rechnung) : List Mangel :=
  if kleinbetrag u r then mangelKlein r ++ mangelReverseCharge u r else mangelVoll u r

/-- Die Rechnung erfüllt alle geprüften Pflichtangaben (Grenzen: „Nicht modelliert“ im Dateikopf). -/
def ordnungsgemaess (u : Umstaende) (r : Rechnung) : Bool := (mangel u r).isEmpty

/-! ## Sätze -/

/-- Wer alle Pflichtangaben der vollen Rechnung hat, hat auch die der Kleinbetragsrechnung. -/
theorem voll_genuegt_klein (u : Umstaende) (r : Rechnung) (h : mangelVoll u r = []) :
    mangelKlein r = [] := by
  simp only [mangelVoll, wenn, List.append_eq_nil_iff, ite_eq_right_iff, reduceCtorEq] at h
  simp only [mangelKlein, wenn]
  simp_all

/-- Die Kleinbetragsrechnung braucht keine UID und keine Nummer: Mit nur den fünf Angaben des Abs 6
    (und dem Ausstellungsdatum) ist eine Rechnung über 300 Euro in Ordnung. -/
theorem klein_ohne_uid_genuegt :
    ordnungsgemaess { sonderfall := .keiner } { gesamtbetrag := 30000, empfaenger := false, nummer := false, steuerbetrag := false } = true := by
  decide

/-- Die Grenze: 400 Euro sind noch Kleinbetrag, 400,01 Euro nicht (außerhalb der Ausschlüsse). -/
theorem grenze_400 (u : Umstaende) (hr : u.reverseChargeEu = false) (hs : u.sonderfall.schliesstAus = false) :
    kleinbetrag u { gesamtbetrag := 40000 } = true ∧
    kleinbetrag u { gesamtbetrag := 40001 } = u.kleinunternehmer := by
  cases h : u.kleinunternehmer <;> simp [kleinbetrag, kleinGrenze, h, hr, hs]

/-- Die UID des Leistungsempfängers ist erst über 10 000 Euro nötig: bei 10 000 Euro nicht, bei
    10 000,01 Euro an einen Unternehmer im Inland schon. -/
theorem uid_empfaenger_ab_10000 :
    mangel { sonderfall := .keiner, anUnternehmer := true } { gesamtbetrag := 1000000 } = [] ∧
    mangel { sonderfall := .keiner, anUnternehmer := true } { gesamtbetrag := 1000001 } = [.uidEmpfaengerFehlt] := by decide

/-- Bei Reverse Charge nennt die Rechnung die UID des Empfängers und den Hinweis, aber keinen
    Steuerbetrag; ein Steuerausweis ist ein Mangel. -/
theorem reverse_charge_ohne_steuerausweis :
    mangel { sonderfall := .keiner, reverseCharge := true }
      { gesamtbetrag := 500000, uidEmpfaenger := true, hinweisSteuerschuldnerschaft := true,
        steuerbetrag := false } = [] ∧
    mangel { sonderfall := .keiner, reverseCharge := true }
      { gesamtbetrag := 500000, uidEmpfaenger := true, hinweisSteuerschuldnerschaft := true,
        steuerbetrag := true } = [.steuerAusgewiesenTrotzReverseCharge] := by decide

/-- Keine Kleinbetragsrechnung bei Reverse Charge im übrigen Gemeinschaftsgebiet, auch bei 100
    Euro. -/
theorem kein_klein_bei_reverse_charge_eu (r : Rechnung) :
    kleinbetrag { sonderfall := .keiner, reverseChargeEu := true } r = false := by
  simp [kleinbetrag]

/-- Ein Kleinunternehmer (§ 6 Abs 1 Z 27) darf bei jedem Betrag vereinfacht abrechnen, außer bei
    Reverse Charge im übrigen Gemeinschaftsgebiet (Abs 6 letzter Satz) und in den Sonderfällen
    (`sonderfall_schliesst_klein_aus`). -/
example : kleinbetrag { sonderfall := .keiner, kleinunternehmer := true } { gesamtbetrag := 5000000 } = true ∧
    kleinbetrag { sonderfall := .keiner, kleinunternehmer := true, reverseChargeEu := true } { gesamtbetrag := 5000000 } =
      false := by decide

/-- Reverse Charge im Inland unter 400 Euro (etwa eine Bauleistung über 300 Euro): Auch die
    Kleinbetragsrechnung braucht UID des Empfängers und Hinweis und darf keinen Steuerbetrag
    ausweisen (Abs 1a). Mit diesen Angaben ist sie in Ordnung. -/
theorem reverse_charge_auch_klein :
    mangel { sonderfall := .keiner, reverseCharge := true } { gesamtbetrag := 30000 } =
      [.uidEmpfaengerFehlt, .hinweisSteuerschuldnerschaftFehlt,
       .steuerAusgewiesenTrotzReverseCharge] ∧
    mangel { sonderfall := .keiner, reverseCharge := true }
      { gesamtbetrag := 30000, uidEmpfaenger := true, hinweisSteuerschuldnerschaft := true,
        steuerbetrag := false } = [] := by decide

/-- Bei Reverse Charge über 10 000 Euro erscheint die fehlende UID des Empfängers nur einmal. -/
example : mangel { sonderfall := .keiner, reverseCharge := true, anUnternehmer := true }
    { gesamtbetrag := 1000001, hinweisSteuerschuldnerschaft := true, steuerbetrag := false } =
      [.uidEmpfaengerFehlt] := by decide

/-- Fehlt das Leistungsdatum, ist die Rechnung mangelhaft: bei der vollen wie bei der
    Kleinbetragsrechnung. -/
theorem leistungsdatum_pflicht (u : Umstaende) (r : Rechnung) (h : r.leistungsdatum = false) :
    Mangel.leistungsdatumFehlt ∈ mangel u r := by
  unfold mangel
  split
  · simp [mangelKlein, wenn, h]
  · simp [mangelVoll, wenn, h]

/-! ## Ausschlüsse der vereinfachten Rechnung -/

/-- § 11 Abs 6 letzter Satz, § 11 Abs 1 Z 2a, Art 11 Abs 5 Anhang: In jedem ausschließenden Sonderfall gibt es
    keine vereinfachte Rechnung, bei jedem Betrag und auch für Kleinunternehmer. (ausgewiesen: entfaltet die Definition) -/
theorem sonderfall_schliesst_klein_aus (u : Umstaende) (r : Rechnung) (h : u.sonderfall.schliesstAus = true) :
    kleinbetrag u r = false := by
  simp [kleinbetrag, h]

/-- In jedem ausschließenden Sonderfall gelten die vollen Pflichtangaben. (ausgewiesen: entfaltet die Definition) -/
theorem sonderfall_volle_rechnung (u : Umstaende) (r : Rechnung) (h : u.sonderfall.schliesstAus = true) :
    mangel u r = mangelVoll u r := by
  simp [mangel, sonderfall_schliesst_klein_aus u r h]

/-- Art 25 Abs 4 und 5, Art 11 Anhang: Bei innergemeinschaftlicher Lieferung und Dreiecksgeschäft fehlt
    nie der Steuerbetrag, ebenso beim neuen Fahrzeug. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_steuerbetrag (u : Umstaende) (r : Rechnung) (h : binnenmarktOhneSteuer u = true) :
    Mangel.steuerbetragFehlt ∉ mangel u r := by
  have hs : u.sonderfall.schliesstAus = true := by
    cases e : u.sonderfall <;> simp_all [binnenmarktOhneSteuer, binnenmarktMitUid, Sonderfall.schliesstAus]
  rw [sonderfall_volle_rechnung u r hs]
  simp [mangelVoll, wenn, h]

/-- 100 Euro mit nur den Angaben der Kleinbetragsrechnung: ohne Sonderfall in Ordnung; als Versandhandel
    oder Einfuhr-Versandhandel fehlen Empfänger und Nummer. -/
example :
    let r : Rechnung := { gesamtbetrag := 10000, empfaenger := false, nummer := false }
    mangel { sonderfall := .keiner } r = [] ∧
    mangel { sonderfall := .versandhandel } r = [.empfaengerFehlt, .nummerFehlt] ∧
    mangel { sonderfall := .einfuhrVersandhandelLitB } r = [.empfaengerFehlt, .nummerFehlt] ∧
    mangel { sonderfall := .einfuhrVersandhandelLitA true } r = [.empfaengerFehlt, .nummerFehlt] ∧
    mangel { sonderfall := .einfuhrVersandhandelLitA false } r = [] := by decide

/-- Fehlt in einem Sonderfall jede Angabe, meldet die volle Rechnung jede einzeln. -/
example : mangel { sonderfall := .versandhandel }
    { gesamtbetrag := 10000, leistender := false, empfaenger := false, leistungsbeschreibung := false,
      leistungsdatum := false, entgelt := false, steuersatz := false, steuerbetrag := false,
      ausstellungsdatum := false, nummer := false } =
    [.leistenderFehlt, .empfaengerFehlt, .leistungsbeschreibungFehlt, .leistungsdatumFehlt, .entgeltFehlt,
     .steuersatzFehlt, .steuerbetragFehlt, .ausstellungsdatumFehlt, .nummerFehlt] := by decide

/-- § 19 Abs 1 zweiter Satz und Abs 1c, 100 Euro: volle Rechnung mit UID und Hinweis, ohne Steuerausweis. -/
example :
    let r : Rechnung :=
      { gesamtbetrag := 10000, uidEmpfaenger := true, hinweisSteuerschuldnerschaft := true,
        steuerbetrag := false }
    mangel { sonderfall := .paragraf19Abs1Satz2 } r = [] ∧
    mangel { sonderfall := .paragraf19Abs1c } r = [] ∧
    mangel { sonderfall := .paragraf19Abs1c } { r with nummer := false, steuerbetrag := true } =
      [.nummerFehlt, .steuerAusgewiesenTrotzReverseCharge] ∧
    mangel { sonderfall := .paragraf19Abs1Satz2 }
      { r with uidEmpfaenger := false, hinweisSteuerschuldnerschaft := false } =
        [.uidEmpfaengerFehlt, .hinweisSteuerschuldnerschaftFehlt] := by decide

/-- Innergemeinschaftliche Lieferung und Dreiecksgeschäft, 100 Euro ohne Steuerbetrag: mit beiden UID in
    Ordnung (beim Dreiecksgeschäft auch mit Hinweis); ohne die eigene UID nicht. Ein ausgewiesener
    Steuerbetrag ist hier kein eigener Mangel des Modells. -/
example :
    let r : Rechnung :=
      { gesamtbetrag := 10000, uidEmpfaenger := true, uidLeistender := true, steuerbetrag := false }
    let d := { r with hinweisSteuerschuldnerschaft := true }
    mangel { sonderfall := .innergemeinschaftlicheLieferung } r = [] ∧
    mangel { sonderfall := .innergemeinschaftlicheLieferung }
      { r with uidLeistender := false, uidEmpfaenger := false } =
        [.uidEmpfaengerFehlt, .uidLeistenderFehlt] ∧
    mangel { sonderfall := .dreiecksgeschaeft } d = [] ∧
    mangel { sonderfall := .dreiecksgeschaeft } r = [.hinweisSteuerschuldnerschaftFehlt] ∧
    mangel { sonderfall := .dreiecksgeschaeft } { d with uidLeistender := false } =
      [.uidLeistenderFehlt] ∧
    mangel { sonderfall := .dreiecksgeschaeft } { d with steuerbetrag := true } = [] ∧
    mangel { sonderfall := .neuesFahrzeug } { r with uidLeistender := false, uidEmpfaenger := false } = [] ∧
    kleinbetrag { sonderfall := .neuesFahrzeug } r = false := by decide

/-- § 11 Abs 1a Satz 3: Im übrigen Gemeinschaftsgebiet gelten UID, Hinweis und kein Steuerausweis. -/
example : mangel { sonderfall := .keiner, reverseChargeEu := true } { gesamtbetrag := 10000 } =
    [.uidEmpfaengerFehlt, .hinweisSteuerschuldnerschaftFehlt,
     .steuerAusgewiesenTrotzReverseCharge] := by decide

/-! ## Rechnungsausstellung und Steuerschuld -/

/-- § 11 Abs 1 Z 1 Satz 4: Die Rechnung ist innerhalb von sechs Monaten nach Ausführung des Umsatzes
    auszustellen: bis zum Tag, der dem Tag der Ausführung (`leistung`) sechs Monate später entspricht. Ob ein Ende an
    einem freien Tag rückt, sagt das Gesetz nicht (`offen` bis zum spätesten Ende). -/
def fristEingehalten (leistung ausstellung : Datum) (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  inFristVerschiebungOffen k (leistung.plusMonate 6) ausstellung

/-- § 11 Abs 12 und 14: Wer mehr Steuer ausweist, als er schuldet, schuldet den ausgewiesenen
    Betrag (ohne Berichtigung); wer ohne Leistung oder als Nichtunternehmer Steuer ausweist, schuldet
    den ganzen ausgewiesenen Betrag. Hier: die zusätzlich geschuldete Steuer, `ausgewiesen` und
    `geschuldet` in Cent. Berichtigung (`berichtigt`) beseitigt die Schuld (Abs 12). -/
def schuldetAufGrundRechnung (ausgewiesen geschuldet : Nat) (berichtigt : Bool) : Nat :=
  if berichtigt then 0 else ausgewiesen - geschuldet

example : fristEingehalten ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧ fristEingehalten ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧
    fristEingehalten ⟨2027, 1, 15⟩ ⟨2027, 7, 31⟩ = .nein ∧ fristEingehalten ⟨2027, 1, 30⟩ ⟨2027, 7, 30⟩ = .ja ∧
    fristEingehalten ⟨2027, 1, 31⟩ ⟨2027, 7, 31⟩ = .ja ∧ fristEingehalten ⟨2027, 1, 31⟩ ⟨2027, 8, 2⟩ = .offen := by
  decide +kernel

example : schuldetAufGrundRechnung 20000 10000 false = 10000 ∧
    schuldetAufGrundRechnung 20000 10000 true = 0 ∧ schuldetAufGrundRechnung 10000 10000 false = 0 := by
  decide

end AustrianLawLean.UStG.Rechnung
