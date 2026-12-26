import AustrianLawLean.Grundlagen.Meldefrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schaden melden, Auskunft geben, Belege vorlegen (§§ 33, 34 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 33 (`NOR12026448`), § 34 (`NOR12026449`).

Ist etwas passiert, hat der Kunde drei Pflichten:

* **Melden:** unverzüglich, sobald er vom Versicherungsfall weiß.
* **Auskunft geben,** wenn der Versicherer fragt.
* **Belege vorlegen,** soweit ihm das zumutbar ist.

Das Gesetz selbst knüpft daran keine Strafe. Nur wenn der Vertrag es vorsieht, kann der Versicherer die Leistung verweigern, und auch dann nur in den Grenzen des § 6 (`VersVG.Obliegenheit`). Hat er rechtzeitig auf anderem Weg vom Schaden erfahren, kann er sich auf die fehlende Meldung nicht berufen.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 33, 34 (Justiz), dazu Suche in den Entscheidungstexten.

*Meldung*

* **OGH 7 Ob 168/23s** (`ECLI:AT:OGH0002:2024:0070OB00168.23S.0417.000`): In der Haftpflichtversicherung beginnt die Pflicht, »wenn dem Versicherungsnehmer klar werden muss«, dass Ersatzpflichten entstehen könnten. Für Schäden, die der Vertrag ausschließt, »besteht keine Anzeigepflicht«.
* **OGH RS0080170** (`ECLI:AT:OGH0002:1986:RS0080170`): Es genügt die Nachricht, dass etwas passiert ist, wofür der Versicherer nach Ansicht des Kunden zahlen muss.
* **OGH 7 Ob 52/22f** (`ECLI:AT:OGH0002:2022:0070OB00052.22F.0629.000`): Ohne Vereinbarung gibt es keine Leistungsfreiheit. Hat der Geschädigte den Unfall rechtzeitig gemeldet, schadet es dem Kunden auch dann nicht, wenn er seine eigene Meldung in Täuschungsabsicht unterließ.
* **OGH RS0080759** (`ECLI:AT:OGH0002:1935:RS0080759`): Nachforschen muss der Versicherer nicht.

*Auskunft und Belege*

* **OGH RS0080185** (`ECLI:AT:OGH0002:1964:RS0080185`): Der Versicherer darf verlangen, was »er für notwendig hält«, muss die Notwendigkeit aber beweisen. **OGH RS0080203** (`ECLI:AT:OGH0002:1978:RS0080203`): Es genügt, dass die Auskunft »abstrakt zur Aufklärung des Schadensereignisses geeignet ist«.
* **OGH RS0080422** (`ECLI:AT:OGH0002:1976:RS0080422`): »Eine spätere Berichtigung unwahrer Angaben« hilft nicht mehr.
* **OGH RS0080338** (`ECLI:AT:OGH0002:1978:RS0080338`): Kann der Kunde Belege oder Auskünfte nicht beschaffen, »haben die Erhebungen als abgeschlossen zu gelten«. Die Leistung wird dann fällig.
* **OGH RS0111474** (`ECLI:AT:OGH0002:1998:RS0111474`): Haben beide den Wert der Sache vorab festgelegt, muss der Kunde ihn nicht nochmals belegen. Ficht der Versicherer diesen Wert an, »leben die beiden Obliegenheiten wieder voll auf«.
* **OGH 7 Ob 3/23a** (`ECLI:AT:OGH0002:2023:0070OB00003.23A.0419.000`): Eine Klausel, die Belege ohne Rücksicht auf die Zumutbarkeit verlangt, ist unzulässig (§ 34a).

## Befunde

* **Eine fremde Meldung genügt** (`leistungsfreiheit_beispiele`): Weiß der Versicherer rechtzeitig vom Schaden, ist egal, von wem.
* **Ohne Vereinbarung keine Folge** (`versvg_meldung_folge`).
* **Unmögliches muss niemand vorlegen** (`versvg_auskunft_belege`), und der Versicherer kann die Zahlung damit nicht hinauszögern.

## Auslegung

* **§ 33 Abs 1, „Kenntnis“:** Das Gesetz stellt auf das Wissen des Kunden ab. In der Haftpflichtversicherung reicht nach dem OGH, dass ihm mögliche Ersatzpflichten klar werden müssen. Das Modell nimmt als Eingabe, ob das der Fall ist.
* **Umfang des Ausschlusses:** 7 Ob 168/23s betrifft einen Schaden, der klar ausgeschlossen ist. Ist zweifelhaft, ob der Vertrag deckt, lässt das Modell die Pflicht `offen`.

## Nicht modelliert

* Welche Folgen eine verletzte Pflicht im Einzelnen hat: `VersVG.Obliegenheit`. Sonderregeln für die Kfz-Haftpflicht: `KHVG.Obliegenheit`.
* Bis wann eine fremde Meldung noch „rechtzeitig“ ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34 VersVG (Meldung des Versicherungsfalls, Auskunft und Belege), OGH 7 Ob 168/23s, 7 Ob 52/22f, RS0080338 | `versicherungsfall_unverzueglich`, `leistungsfreiheit_beispiele`, `versvg_meldung_pflicht`, `versvg_meldung_folge`, `versvg_auskunft_belege`

namespace AustrianLawLean.VersVG.Anzeige

open AustrianLawLean.Grundlagen (Meldefrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 33 Abs 1: Frist der Anzeige nach Kenntnis vom Versicherungsfall.

* @key p33/abs1/satz1 -/
def anzeigeFrist : Meldefrist := .unverzueglich

/-- **§ 33 Abs 1 mit OGH 7 Ob 168/23s:** Muss der Kunde melden? `weiss`: Er weiß vom Versicherungsfall, oder in der Haftpflichtversicherung: Ihm muss klar sein, dass Ersatzpflichten entstehen könnten. `gedeckt`: Der Vertrag umfasst einen solchen Schaden; `offen`, wenn das zweifelhaft ist.

* @key p33/abs1/satz1 -/
def mussMelden (weiss : Bool) (gedeckt : Wertung) : Wertung := (Wertung.ofBool weiss).und gedeckt

/-- § 33 Abs 2: Kann sich der Versicherer auf eine vereinbarte Leistungsfreiheit wegen unterbliebener Anzeige berufen?
    Ausgeschlossen, wenn er anders rechtzeitig Kenntnis erlangt hat (mehr sagt Abs 2 nicht). Das gilt auch, wenn der Kunde in Täuschungsabsicht schwieg (OGH 7 Ob 52/22f).

* @key p33/abs2/satz1 -/
def berufungAusgeschlossen (andersRechtzeitigBekannt : Bool) : Bool := andersRechtzeitigBekannt

/-- **§ 33 mit OGH 7 Ob 52/22f:** Kommt Leistungsfreiheit wegen einer fehlenden Meldung überhaupt in Betracht? Nur wenn der Vertrag sie vorsieht und der Versicherer nicht anders davon wusste. Ob sie eintritt, sagt dann § 6 Abs 3. -/
def leistungsfreiheitMoeglich (vereinbart andersRechtzeitigBekannt : Bool) : Bool := vereinbart && !berufungAusgeschlossen andersRechtzeitigBekannt

/-- **§ 34:** Muss der Kunde liefern, was der Versicherer verlangt? `geeignet`: Es kann zur Klärung von Schaden oder Leistung beitragen. `moeglich`: Bei einer Auskunft kennt er die Tatsachen oder kann sie herausfinden; bei einem Beleg ist ihm die Beschaffung zumutbar.

* @key p34/abs1/satz1
* @key p34/abs2/satz1 -/
def mussLiefern (geeignet moeglich : Bool) : Bool := geeignet && moeglich

/-- **OGH RS0080338:** Steht das Verlangen der Fälligkeit der Leistung noch im Weg? Nur solange der Kunde etwas schuldet und nicht geliefert hat. -/
def haeltZahlungAuf (geeignet moeglich geliefert : Bool) : Bool := mussLiefern geeignet moeglich && !geliefert

/-! ## Sätze -/

/-- **Melden heißt unverzüglich melden.** -/
theorem versicherungsfall_unverzueglich : anzeigeFrist = .unverzueglich := by decide

/-- **Weiß der Versicherer es rechtzeitig von anderen,** kann er sich auf die fehlende Meldung nicht berufen. -/
theorem leistungsfreiheit_beispiele :
    berufungAusgeschlossen true = true ∧ berufungAusgeschlossen false = false := by decide

/-- **Gemeldet wird, was man weiß und was versichert sein kann.** -/
theorem versvg_meldung_pflicht :
    mussMelden true .ja = .ja ∧ mussMelden false .ja = .nein ∧ mussMelden true .nein = .nein ∧ mussMelden true .offen = .offen := by decide

/-- **Ohne Vereinbarung bleibt eine fehlende Meldung ohne Folge für die Leistung.** -/
theorem versvg_meldung_folge :
    leistungsfreiheitMoeglich true false = true ∧ leistungsfreiheitMoeglich true true = false ∧
    leistungsfreiheitMoeglich false false = false := by decide

/-- **Was der Kunde nicht beschaffen kann, schuldet er nicht,** und es hält die Zahlung nicht auf. -/
theorem versvg_auskunft_belege :
    mussLiefern true true = true ∧ mussLiefern true false = false ∧ mussLiefern false true = false ∧
    haeltZahlungAuf true true false = true ∧ haeltZahlungAuf true true true = false ∧ haeltZahlungAuf true false false = false := by decide

end AustrianLawLean.VersVG.Anzeige
