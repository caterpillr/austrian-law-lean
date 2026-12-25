import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Hauptmietzinserhoehung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.MRG.VeraenderungErsatz

/-!
# Gemeinschaftsanlagen und Betriebskostenabrechnung im Mietrecht (§ 24 und § 21 Abs 3 bis 5 MRG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (MRG, Gesetzesnummer `10002531`): § 21 (`NOR40008322`), § 24 (`NOR12040719`). § 21 Abs 5 verweist auf § 20 Abs 4 (`NOR40105101`).

Zitate:
* **§ 24 Abs 1 MRG:** „Ist der Hauptmieter eines Mietgegenstandes auf Grund des Mietvertrags oder einer anderen Vereinbarung berechtigt, eine der gemeinsamen Benützung der Bewohner dienende Anlage des Hauses, wie einen Personenaufzug, eine gemeinsame Wärmeversorgungsanlage oder eine zentrale Waschküche zu benützen, so bestimmt sich sein Anteil an den Gesamtkosten des Betriebes dieser Anlage – soweit nicht das Heizkostenabrechnungsgesetz anzuwenden ist – nach den Grundsätzen des § 17.“
* **§ 24 Abs 2 MRG:** „Zu den besonderen Aufwendungen im Sinn des Abs. 1 zählen auch die Kosten für die Betreuung von Grünanlagen sowie für den Betrieb von sonstigen Gemeinschaftsanlagen, die allen Mietern zur Verfügung stehen.“
* **§ 24 Abs 3 MRG:** „Im übrigen gilt § 21 Abs. 3 bis 5 sinngemäß.“
* **§ 21 Abs 3 MRG** (`NOR40008322`): „Der Vermieter darf zur Deckung der im Lauf eines Kalenderjahres fällig werdenden Betriebskosten und öffentlichen Abgaben zu jedem Zinstermin einen gleichbleibenden Teilbetrag zur Anrechnung bringen (Jahrespauschalverrechnung), der vom Gesamtbetrag der Betriebskosten und der öffentlichen Abgaben des vorausgegangenen Kalenderjahres zu errechnen ist und im Fall einer zwischenzeitlichen Erhöhung von Betriebskosten oder den öffentlichen Abgaben um höchstens 10 vH überschritten werden darf.“ „Der Vermieter hat die im Lauf des Kalenderjahres fällig gewordenen Betriebskosten und öffentlichen Abgaben spätestens zum 30. Juni des folgenden Kalenderjahres abzurechnen; er hat die Abrechnung an einer geeigneten Stelle im Haus zur Einsicht durch die Hauptmieter aufzulegen und den Hauptmietern in geeigneter Weise Einsicht in die Belege – bei Belegen auf Datenträgern Einsicht in Ausdrucke der Belege – zu gewähren.“ „In den Fällen einer Jahrespauschalverrechnung beginnt die einjährige Frist zur Geltendmachung der Betriebskosten und öffentlichen Abgaben mit Ablauf des Kalenderjahres zu laufen, in dem die Betriebskosten und öffentlichen Abgaben gegenüber dem Vermieter fällig geworden sind.“ „Ergibt sich aus der Abrechnung ein Überschuß zugunsten der Hauptmieter, so ist der Überschußbetrag zum übernächsten Zinstermin zurückzuerstatten.“ „Ergibt sich aus der Abrechnung ein Fehlbetrag zu Lasten der Hauptmieter, so haben die Hauptmieter den Fehlbetrag zum übernächsten Zinstermin zu entrichten.“
* **§ 21 Abs 4 MRG:** „Macht der Vermieter von der Jahrespauschalverrechnung nach Abs. 3 nicht Gebrauch, so hat der Mieter den auf seinen Mietgegenstand entfallenden Anteil an den Betriebskosten und den laufenden öffentlichen Abgaben an den Vermieter am 1. eines jeden Kalendermonats zu entrichten, wenn ihm dessen Höhe vorher unter Vorlage der Rechnungsbelege nachgewiesen wird; dabei kann der Vermieter jeweils die Betriebskosten und Abgaben in Anschlag bringen, die spätestens am genannten Tag fällig werden.“ „In jedem dieser Fälle sind die Betriebskosten und Abgaben nur zu entrichten, wenn dem Mieter deren Höhe wenigstens drei Tage vorher unter Vorlage der Rechnungsbelege nachgewiesen wird.“ „Betriebskosten und Abgaben,deren Fälligkeit vor mehr als einem Jahr eingetreten ist, können nicht mehr geltend gemacht werden.“
* **§ 21 Abs 5 MRG:** „Kommt der Vermieter der im Abs. 3 ausgesprochenen Verpflichtung zur Legung der Abrechnung und Einsichtgewährung in die Belege nicht nach, so gilt § 20 Abs. 4.“
* **§ 24 Abs 2a MRG:** „Können bei Gemeinschaftsanlagen die Energiekosten den Benützern zugeordnet werden, so dürfen diese Energiekosten in pauschalierter Form (zum Beispiel durch Münzautomaten) von den Benützern eingehoben werden. Diese Entgelte sind in der Abrechnung als Einnahmen auszuweisen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu anderen Modulen

§ 24 Abs 3 erklärt § 21 Abs 3 bis 5 für Gemeinschaftsanlagen sinngemäß anwendbar; die Funktionen dazu rechnen daher beides. Der Katalog der Betriebskosten (§ 21 Abs 1 und 2) ist nicht gerechnet. Den Zinstermin liefert `MRG.VeraenderungErsatz.naechsterZinstermin`, die materielle Frist `Grundlagen.MaterielleFrist.inFrist`.

§ 24 steht im II. Hauptstück und gilt nur in der Vollanwendung (§ 1 Abs 4 und 5 MRG nennen ihn nicht); den Bereich liefert `MRG.Anwendungsbereich.gilt`. Bei gemeinnützigen Bauvereinigungen (§ 1 Abs 3) entscheidet § 20 WGG, hier nicht gerechnet. Ob das HeizKG die Heiz- und Warmwasserkosten regelt, rechnet `HeizKG.Verhaeltnis`; dann gibt § 24 Abs 1 keinen Anteil. Der Anteil nach Nutzflächen ist der des § 17 Abs 1 (`MRG.Hauptmietzinserhoehung.kostenanteil`).

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "MRG § 24"`, 40 Treffer, die ersten 20 gelistet. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **OGH RS0069987:** Kriterium einer Gemeinschaftsanlage sei, dass es jedem Mieter rechtlich freisteht, sie gegen Beteiligung an den Betriebskosten zu benützen.
* **OGH RS0070297** (Anlagen, die schon nach ihrer Art der gemeinsamen Benützung dienen; keine Gemeinschaftsanlage, wenn einzelne Mieter ein darüber hinausgehendes Entgelt verlangen oder andere ausschließen dürfen).
* **OGH RS0070271** (bei Abs 2 kommt es auf eine Benützungsvereinbarung nicht an, wenn alle Mieter die Einrichtung in Anspruch nehmen können).
* **OGH RS0143705** (2026: Die Gesamtnutzfläche umfasst die Mietgegenstände mit objektiver Nutzungsmöglichkeit, auch vom Vermieter benützte oder leerstehende).

Zu § 21 Abs 3 bis 5, Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "MRG § 21"`, 115 Treffer, die Rechtssätze der ersten 100 gelesen; die Entscheidungstexte zu RS0070107 (5Ob43/91) und RS0108925 (5Ob419/97x) und 5Ob75/24a im Volltext. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0070107** (Pauschalraten sind keine Akontozahlungen: Schuldner oder Gläubiger von Fehlbetrag und Überschuss ist, wer zum zweiten Zinstermin nach der Abrechnung Mieter ist) und **RS0069893** (ebenso für den Fehlbetrag).
* **OGH RS0070049** (ECLI:AT:OGH0002:1991:RS0070049, 5Ob101/91): »Unter "Geltendmachung" von Bewirtschaftungskosten ist deren Bekanntgabe und Nachweis zu verstehen. Im Falle der Einzelvorschreibung hat dies durch die in § 21 Abs 4 MRG näher beschriebene Vorlage der einzelnen Rechnungsbelege zu geschehen, im Falle der Pauschalvorschreibung dadurch, daß der Vermieter bis zum 30.06. die das vorausgegangene Kalenderjahr umfassende Abrechnung beim Hausbesorger oder an einer sonst geeigneten Stelle im Haus zur Einsicht durch die Hauptmieter auflegt und den Hauptmietern in geeigneter Weise Einsicht in die Belege gewährt.«
* **OGH RS0112097** und **RS0108925** (bei der Jahrespauschalverrechnung hat der Vermieter ein Jahr ab Ende des Jahres der Fälligkeit, die Kosten durch Legung oder Ergänzung der Abrechnung geltend zu machen).
* **OGH RS0107090** (ohne Pauschale läuft die Präklusivfrist ab Fälligkeit gegenüber dem Vermieter; was nicht rechtzeitig unter Vorlage der Rechnungen fällig gestellt wird, kann nicht mehr verlangt werden).
* **OGH RS0070085** (nach Ablauf der Abrechnungsfrist schuldet der Mieter nicht entrichtete Pauschalraten nicht mehr, nur die tatsächlichen Kosten); hier nicht gerechnet.
* **OGH RS0134893** (der Anspruch des Hauptmieters auf Abrechnung verjährt in 30 Jahren); hier nicht gerechnet.
* **OGH RS0070610** (formelle Anforderungen an die Abrechnung: aufgegliedert und nachvollziehbar, Einsicht in die Belege ersetzt sie nicht); ob sie erfüllt sind, ist Eingabe.

## Spannungen

Der Wortlaut des Abs 1 verweist nur auf die Grundsätze des § 17, dessen Abs 1 alle vermieteten, vom Vermieter benützten oder trotz Vermietbarkeit nicht vermieteten Gegenstände zählt. RS0143705 beschränkt die Gesamtfläche auf die Gegenstände mit objektiver Nutzungsmöglichkeit. Das Modell verlangt die Gesamtfläche als Eingabe; sie ist nach RS0143705 zu bilden.

RS0070049 nennt für die Geltendmachung mit Pauschale die Auflage »bis zum 30.06.«, RS0108925 lässt die Legung oder Ergänzung der Abrechnung binnen der Jahresfrist genügen. Das Modell rechnet die Frist mit dem Ende des Folgejahres (RS0108925) und verlangt wie RS0070049 Auflage und Belegeinsicht.

## Befunde

* **§ 24 gilt nur, wenn das MRG voll anwendbar ist; sonst gibt das Modell keinen Anteil an (`ausserhalb_vollanwendung_kein_anteil`).**
* **§ 24 Abs 1: Der Mieter trägt seinen Anteil nach Nutzfläche nur, wenn er die Anlage benützen darf; unter dem HeizKG gibt § 24 keinen Anteil (`ohne_berechtigung_kein_anteil`, `heizkg_ohne_anteil`, `aufzug_beispiel`).**
* **§ 24 Abs 3: Die Jahrespauschale darf die Kosten des Vorjahres nur bei einer zwischenzeitlichen Erhöhung und höchstens um 10 vH übersteigen; abzurechnen ist bis 30. Juni des Folgejahres (`pauschale_hoechstens_zehn_prozent`, `anlagen_abrechnung_grenzen`).**
* **§ 24 Abs 2: Grünanlagen und Anlagen, die allen Mietern zur Verfügung stehen, gehören auch ohne eigene Vereinbarung dazu (`fuer_alle_ohne_vereinbarung`).**
* **§ 21 Abs 3 und 4: Die Jahresfrist läuft mit Pauschale ab Ende des Fälligkeitsjahres, ohne Pauschale ab der Fälligkeit selbst (`praeklusion_grenztage`).**
* **RS0070049: Die Abrechnung bloß zu schreiben macht die Kosten nicht geltend; sie muss aufliegen und die Belege müssen einsehbar sein (`praeklusion_grenztage`).**
* **Verfallene Kosten ergeben nie einen Fehlbetrag, und der Vermieter kann sie auch nicht mehr einzeln fällig stellen (`verfallene_kosten_kein_fehlbetrag`, `einzelverrechnung_grenztage`).**
* **§ 21 Abs 3: Fehlbetrag und Überschuss treffen, wer am übernächsten Zinstermin nach der Abrechnung Mieter ist (`saldo_termin_beispiel`, `saldo_mieterwechsel`).**
* **§ 21 Abs 4: Ohne Pauschale wird der Anteil frühestens am 1. eines Monats fällig, der mindestens drei Tage nach dem Nachweis liegt (`einzelverrechnung_grenztage`).**
* **§ 21 Abs 5: Das Gericht verhält den Vermieter erst, wenn die Abrechnungsfrist abgelaufen ist und ein Hauptmieter es beantragt (`erzwingbar_grenzen`).**
* **§ 24 Abs 2a: Zuordenbare Energiekosten dürfen pauschal eingehoben werden (`muenzautomat_zulaessig`).**

**Annahmen:** (1) Ob die Anlage der gemeinsamen Benützung dient und jedem Mieter rechtlich freisteht, sind Eingaben. (2) Die Gesamtfläche wird als Eingabe vorgegeben. (3) Der Anteil wird auf den Cent abgerundet. (4) Die Jahrespauschale ist die Summe der gleichbleibenden Teilbeträge eines Kalenderjahres. (5) Der 30. Juni ist das Ende einer Frist, in der eine Handlung vorzunehmen ist; ein freier Tag rückt es nach der Regel `r` (Lesart wie bei `KlGG.Pachtzins`). (6) „Wenigstens drei Tage vorher“ heißt: zwischen Nachweis und Fälligkeitstag liegen mindestens drei Kalendertage Abstand (Nachweis am 28. April genügt für den 1. Mai). (7) Die Jahresfrist ist eine materielle Frist; ein freier letzter Tag rückt sie auf den nächsten Werktag. (8) `saldo` rechnet mit den rechtzeitig geltend gemachten Kosten; was verfallen ist, gibt `anrechenbareKosten` mit 0 an.

## Nicht modelliert

* Aus § 21 Abs 3 und 4: die gleichbleibende Höhe der Teilbeträge und die Errechnung aus dem Vorjahr, die Abschriften auf Kosten des Hauptmieters (Abs 3 Satz 3), die inhaltliche Richtigkeit der Abrechnung.
* Aus § 20 Abs 4, auf den Abs 5 verweist: das Verfahren, die Frist von höchstens 14 Tagen und die Ordnungsstrafe bis 2 000 Euro.
* § 21 Abs 1, 2 und 6: Katalog der Betriebskosten und Abgaben und die ÖNORM-Verordnung.
* Abweichende Verteilungsschlüssel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 und § 21 Abs 3 bis 5 MRG (Gemeinschaftsanlagen, Betriebskostenabrechnung, Präklusion), OGH RS0070107, RS0108925, RS0143705 | `ausserhalb_vollanwendung_kein_anteil`, `aufzug_beispiel`, `praeklusion_grenztage`, `verfallene_kosten_kein_fehlbetrag`, `saldo_mieterwechsel`, `einzelverrechnung_grenztage`

namespace AustrianLawLean.MRG.Gemeinschaftsanlagen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MRG.Hauptmietzinserhoehung (kostenanteil)
open AustrianLawLean.MRG.Anwendungsbereich (Bereich gilt)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.MRG.VeraenderungErsatz (naechsterZinstermin)

/-- § 24 Abs 1 und 2: Trägt der Mieter Kosten der Anlage? Nach Abs 1, wenn er vertraglich berechtigt ist; nach Abs 2 bei
    Grünanlagen und anderen Anlagen, die allen Mietern zur Verfügung stehen, auch ohne Vereinbarung (RS0070271). Eine
    Gemeinschaftsanlage in diesem Sinn steht jedem Mieter gegen Kostenbeteiligung rechtlich frei (RS0069987).
    * @key 10002531/p24/abs2 -/
def traegtKosten (vertraglichBerechtigt fuerAlleVerfuegbar : Bool) : Bool := vertraglichBerechtigt || fuerAlleVerfuegbar

/-- § 24 Abs 1: Anteil an den Betriebskosten der Anlage in Cent: kein Anteil ohne Beitragspflicht; außerhalb der
    Vollanwendung, bei unbekanntem Bereich, unter dem HeizKG und bei anderem Schlüssel `none`.
    * @key 10002531/p24/abs1 -/
def anteil (bereich : Bereich) (heizKG vertraglichBerechtigt fuerAlleVerfuegbar andererSchluessel : Bool)
    (nutzflaeche gesamtNutzflaeche gesamtkostenCent : Nat) : Option Nat :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then none
  else if heizKG then none
  else if traegtKosten vertraglichBerechtigt fuerAlleVerfuegbar then
    kostenanteil nutzflaeche gesamtNutzflaeche gesamtkostenCent andererSchluessel
  else some 0

/-- **Befund:** § 24 gibt nur in der Vollanwendung einen Anteil. -/
theorem ausserhalb_vollanwendung_kein_anteil (n g k : Nat) :
    anteil .teil false true false false n g k = none ∧ anteil .vollausnahme false true false false n g k = none ∧
    anteil .wirtschaftspark false true false false n g k = none ∧ anteil .gemeinnuetzig false true false false n g k = none ∧
    anteil .nichtImMRG false true false false n g k = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [anteil, gilt]

/-- **Befund:** Ohne Berechtigung und ohne Zugang für alle kein Anteil. -/
theorem ohne_berechtigung_kein_anteil (n g k : Nat) : anteil .voll false false false false n g k = some 0 := by
  simp [anteil, gilt, traegtKosten]

/-- **Befund:** Unter dem HeizKG gibt § 24 keinen Anteil. -/
theorem heizkg_ohne_anteil (v f a : Bool) (n g k : Nat) : anteil .voll true v f a n g k = none := by simp [anteil, gilt]

/-- **Befund (§ 24 Abs 2):** Für die Grünanlage, die allen offensteht, zahlt auch, wer nichts vereinbart hat. -/
theorem fuer_alle_ohne_vereinbarung : traegtKosten false true = true ∧ traegtKosten false false = false := by decide

/-- **Befund (Beispiel):** Aufzug, 3 000 Euro im Jahr, 60 m² von 600 m²: 300 Euro. -/
theorem aufzug_beispiel : anteil .voll false true false false 60 600 300000 = some 30000 := by decide

/-- § 24 Abs 2a Satz 1: Dürfen Energiekosten pauschal von den Benützern eingehoben werden? In der Vollanwendung, wenn sie
    ihnen zugeordnet werden können; sonst sagt der Satz nichts (`offen`).
    * @key 10002531/p24/abs2a/satz1
    * @nicht-modelliert 10002531/p24/abs2a/satz2: Ausweis in der Abrechnung. -/
def pauschaleEinhebbar (bereich : Bereich) (energiekostenZuordenbar : Bool) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 == some true && energiekostenZuordenbar then .ja else .offen

/-- **Befund:** Münzautomat bei zuordenbaren Kosten in der Vollanwendung. -/
theorem muenzautomat_zulaessig :
    pauschaleEinhebbar .voll true = .ja ∧ pauschaleEinhebbar .voll false = .offen ∧
    pauschaleEinhebbar .teil true = .offen := by decide

/-! ## Jahrespauschale und Abrechnung (§ 24 Abs 3 mit § 21 Abs 3) -/

/-- § 24 Abs 3 mit § 21 Abs 3 Satz 1: Darf die Summe der Teilbeträge eines Jahres (`pauschaleCent`) angerechnet werden?
    Nicht mehr als die Kosten des Vorjahres (`vorjahrCent`), bei einer zwischenzeitlichen Erhöhung höchstens 10 vH darüber.
    Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p24/abs3
    * @key 10002531/p21/abs3/satz1
    * @nicht-modelliert 10002531/p21/abs1/satz1: Begriff und Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z1: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z1a: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z2: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z3: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z4: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z5: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z6: Katalog der Betriebskosten.
    * @nicht-modelliert 10002531/p21/abs1/z7: Verwaltungsauslagen (§ 22).
    * @nicht-modelliert 10002531/p21/abs1/z8: Hausbetreuung (§ 23).
    * @nicht-modelliert 10002531/p21/abs2: Begriff der öffentlichen Abgaben.
    * @nicht-modelliert 10002531/p21/abs6: Verordnungsermächtigung. -/
def jahrespauschaleZulaessig (bereich : Bereich) (vorjahrCent pauschaleCent : Nat) (zwischenzeitlicheErhoehung : Bool) :
    Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else .ofBool (decide (10 * pauschaleCent ≤ (if zwischenzeitlicheErhoehung then 11 else 10) * vorjahrCent))

/-- **Befund:** Vorjahr 1 000 Euro: ohne Erhöhung höchstens 1 000 Euro, mit Erhöhung höchstens 1 100 Euro. -/
theorem pauschale_hoechstens_zehn_prozent :
    jahrespauschaleZulaessig .voll 100000 100000 false = .ja ∧ jahrespauschaleZulaessig .voll 100000 100001 false = .nein ∧
    jahrespauschaleZulaessig .voll 100000 110000 true = .ja ∧ jahrespauschaleZulaessig .voll 100000 110001 true = .nein ∧
    jahrespauschaleZulaessig .teil 100000 1 false = .offen := by decide

/-- § 24 Abs 3 mit § 21 Abs 3 Satz 2: Ist die am `gelegtAm` gelegte Abrechnung für das Kalenderjahr `jahr` rechtzeitig
    (spätestens am 30. Juni des Folgejahres, an einem freien Tag nach der Regel `r`)? Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p24/abs3
    * @key 10002531/p21/abs3/satz2 -/
def anlagenAbrechnungRechtzeitig (bereich : Bereich) (jahr : Nat) (gelegtAm : Datum)
    (r : Fristende.Regel := .zivilrecht) (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else (r.ende k (Datum.toTag ⟨jahr + 1, 6, 30⟩)).rechtzeitig gelegtAm.toTag

/-- **Befund:** Abrechnung für 2028: Der 30. Juni 2029 ist ein Samstag, rechtzeitig ist noch Montag, der 2. Juli, der 3. nicht;
    ohne Verschiebung (`Regel.keine`) wäre schon der 1. Juli zu spät. -/
theorem anlagen_abrechnung_grenzen :
    anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 2⟩ = .ja ∧ anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 3⟩ = .nein ∧
    anlagenAbrechnungRechtzeitig .voll 2028 ⟨2029, 7, 1⟩ .keine = .nein ∧
    anlagenAbrechnungRechtzeitig .teil 2028 ⟨2029, 6, 1⟩ = .offen := by decide +kernel

/-! ## Abrechnung, Saldo und Präklusion (§ 21 Abs 3 bis 5, nach § 24 Abs 3 auch für Gemeinschaftsanlagen) -/

/-- § 21 Abs 5 mit § 20 Abs 4 Satz 1: Kann das Gericht (die Gemeinde) den Vermieter zur Abrechnung für `jahr` und zur
    Einsicht in die Belege verhalten? Nur bei Jahrespauschalverrechnung, auf Antrag eines Hauptmieters und wenn die
    Abrechnungsfrist bis `heute` abgelaufen ist; `gelegtUndAufgelegt` und `einsichtGewaehrt` sind Wertungen
    (geeignete Stelle und Weise). Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p21/abs5
    * @key 10002531/p21/abs3/satz2
    * @nicht-modelliert 10002531/p21/abs3/satz3: Anspruch auf Abschriften auf eigene Kosten, ohne weitere Voraussetzung. -/
def abrechnungErzwingbar (bereich : Bereich) (pauschalverrechnung : Bool) (jahr : Nat) (heute : Datum)
    (antragHauptmieter : Bool) (gelegtUndAufgelegt einsichtGewaehrt : Wertung) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else if !pauschalverrechnung || !antragHauptmieter then .nein
  else if anlagenAbrechnungRechtzeitig bereich jahr heute == .ja then .nein
  else Wertung.nicht (Wertung.und gelegtUndAufgelegt einsichtGewaehrt)

/-- **Befund:** Abrechnung 2028 (letzter Tag 2. Juli 2029): an diesem Tag noch kein Antrag möglich, ab 3. Juli; wer beides
    erfüllt, wird nicht verhalten. -/
theorem erzwingbar_grenzen :
    abrechnungErzwingbar .voll true 2028 ⟨2029, 7, 2⟩ true .nein .nein = .nein ∧
    abrechnungErzwingbar .voll true 2028 ⟨2029, 7, 3⟩ true .nein .ja = .ja ∧
    abrechnungErzwingbar .voll true 2028 ⟨2029, 7, 3⟩ true .ja .ja = .nein ∧
    abrechnungErzwingbar .voll true 2028 ⟨2029, 7, 3⟩ false .nein .nein = .nein ∧
    abrechnungErzwingbar .voll false 2028 ⟨2029, 7, 3⟩ true .nein .nein = .nein ∧
    abrechnungErzwingbar .teil true 2028 ⟨2029, 7, 3⟩ true .nein .nein = .offen := by decide +kernel

/-- § 21 Abs 3 Satz 4: Macht der Vermieter Kosten, die ihm gegenüber an `faellig` fällig wurden, mit der am `geltend`
    gelegten Abrechnung rechtzeitig geltend? Bei Jahrespauschalverrechnung läuft die Jahresfrist ab dem Ende des
    Kalenderjahres der Fälligkeit (RS0108925). Geltend gemacht ist nur, was aufliegt und zu dem die Belege einsehbar
    sind (RS0070049; `gelegtUndAufgelegt` und `einsichtGewaehrt` wie bei `abrechnungErzwingbar`). Außerhalb der
    Vollanwendung `offen`.
    * @key 10002531/p21/abs3/satz4 -/
def geltendMitPauschale (bereich : Bereich) (faellig geltend : Datum) (gelegtUndAufgelegt einsichtGewaehrt : Wertung)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else Wertung.und (inFrist k ⟨faellig.jahr + 1, 12, 31⟩ geltend) (Wertung.und gelegtUndAufgelegt einsichtGewaehrt)

/-- § 21 Abs 4 Satz 3: Ohne Jahrespauschale verfallen Kosten, deren Fälligkeit vor mehr als einem Jahr eingetreten ist
    (RS0107090). `geltend` ist der Tag, an dem die Höhe unter Vorlage der Rechnungsbelege nachgewiesen wird (RS0070049).
    Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p21/abs4/satz3 -/
def geltendOhnePauschale (bereich : Bereich) (faellig geltend : Datum)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else inFrist k (faellig.plusJahre 1) geltend

/-- **Befund (Grenztage):** Fällig am 10. März 2028: mit Pauschale bis 31. Dezember 2029 (Montag), ohne Pauschale bis zum
    Jahrestag; der 10. März 2029 ist ein Samstag, also noch Montag, der 12. März. -/
theorem praeklusion_grenztage :
    geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 12, 31⟩ .ja .ja = .ja ∧ geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2030, 1, 2⟩ .ja .ja = .nein ∧
    geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 6, 1⟩ .nein .ja = .nein ∧ geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 6, 1⟩ .ja .nein = .nein ∧
    geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 6, 1⟩ .offen .ja = .offen ∧ geltendMitPauschale .voll ⟨2028, 3, 10⟩ ⟨2030, 1, 2⟩ .offen .offen = .nein ∧
    geltendOhnePauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 3, 12⟩ = .ja ∧ geltendOhnePauschale .voll ⟨2028, 3, 10⟩ ⟨2029, 3, 13⟩ = .nein ∧
    geltendOhnePauschale .teil ⟨2028, 3, 10⟩ ⟨2028, 4, 1⟩ = .offen ∧
    geltendMitPauschale .voll ⟨2026, 3, 10⟩ ⟨2027, 12, 31⟩ .ja .ja = .ja ∧
    geltendMitPauschale .teil ⟨2028, 3, 10⟩ ⟨2028, 4, 1⟩ .ja .ja = .offen := by decide +kernel

/-- § 21 Abs 3 Satz 5 und 6: der übernächste Zinstermin nach der am `abrechnung` gelegten Abrechnung (`zinstag`: nach
    § 15 Abs 3 der Fünfte, soweit nichts anderes vereinbart ist). -/
def saldoTermin (abrechnung : Datum) (zinstag : Nat) : Datum :=
  naechsterZinstermin (naechsterZinstermin abrechnung zinstag) zinstag

/-- **Befund (Beispiel):** Abrechnung am 30. Juni 2029: der übernächste Fünfte ist der 5. August. -/
theorem saldo_termin_beispiel : saldoTermin ⟨2029, 6, 30⟩ 5 = ⟨2029, 8, 5⟩ ∧ saldoTermin ⟨2029, 7, 5⟩ 5 = ⟨2029, 9, 5⟩ := by
  decide +kernel

/-- Ergebnis der Jahresabrechnung für einen Mietgegenstand. -/
inductive Saldo | fehlbetrag (cent : Nat) | ueberschuss (cent : Nat) | ausgeglichen
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 4: Mit welchem Betrag gehen Kosten von `cent` in die Abrechnung ein, wenn die Geltendmachung
    `rechtzeitig` ist (`geltendMitPauschale`)? Rechtzeitig geltend gemachte voll, verfallene mit 0; offen bleibt offen. -/
def anrechenbareKosten (rechtzeitig : Wertung) (cent : Nat) : Option Nat :=
  match rechtzeitig with
  | .ja => some cent
  | .nein => some 0
  | .offen => none

/-- § 21 Abs 3 Satz 5 und 6: Saldo aus den rechtzeitig geltend gemachten anteiligen Kosten des Jahres und den
    angerechneten Teilbeträgen (in Cent). -/
def saldo (geltendeKostenCent pauschaleCent : Nat) : Saldo :=
  if pauschaleCent < geltendeKostenCent then .fehlbetrag (geltendeKostenCent - pauschaleCent)
  else if geltendeKostenCent < pauschaleCent then .ueberschuss (pauschaleCent - geltendeKostenCent)
  else .ausgeglichen

/-- **Befund (Grenzfälle):** Kosten über den Teilbeträgen geben einen Fehlbetrag, darunter einen Überschuss, gleich hoch keinen. -/
theorem saldo_grenzfaelle :
    saldo 1200 1000 = .fehlbetrag 200 ∧ saldo 1000 1200 = .ueberschuss 200 ∧ saldo 1000 1000 = .ausgeglichen := by decide

/-- **Befund:** Kosten, die verfallen sind, ergeben nie einen Fehlbetrag, gleich wie hoch die Teilbeträge waren. -/
theorem verfallene_kosten_kein_fehlbetrag (cent pauschale fehlbetrag : Nat) :
    (anrechenbareKosten .nein cent).map (saldo · pauschale) ≠ some (.fehlbetrag fehlbetrag) := by
  by_cases h : 0 < pauschale <;> simp [anrechenbareKosten, saldo, h]

/-- Beispiele: rechtzeitig 1200 gegen 1000 Teilbeträge gibt 200 Fehlbetrag, verfallen 1000 Überschuss, offen kein Ergebnis. -/
example :
    (anrechenbareKosten .ja 1200).map (saldo · 1000) = some (.fehlbetrag 200) ∧
    (anrechenbareKosten .nein 1200).map (saldo · 1000) = some (.ueberschuss 1000) ∧
    anrechenbareKosten .offen 1200 = none := by decide

/-- § 21 Abs 3 Satz 5 und 6 nach RS0070107: Trifft der Saldo (Zahlung oder Rückerstattung) diesen Hauptmieter? Er ist es,
    wenn er zum übernächsten Zinstermin Mieter ist; `mietende = none` heißt aufrecht. Außerhalb der Vollanwendung `offen`.
    * @key 10002531/p21/abs3/satz5
    * @key 10002531/p21/abs3/satz6 -/
def saldoTrifft (bereich : Bereich) (abrechnung : Datum) (zinstag : Nat) (mietbeginn : Datum) (mietende : Option Datum) :
    Wertung :=
  if gilt bereich .gemeinschaftsanlagen24 != some true then .offen
  else
    let t := saldoTermin abrechnung zinstag
    .ofBool (Datum.le mietbeginn t && (mietende.map (Datum.le t)).getD true)

/-- **Befund (Mieterwechsel):** Abrechnung am 30. Juni 2029, Termin 5. August: Wer am 31. Juli auszieht, zahlt nicht und
    bekommt nichts; wer am 1. August einzieht, schuldet den Fehlbetrag auch für das Vorjahr. -/
theorem saldo_mieterwechsel :
    saldoTrifft .voll ⟨2029, 6, 30⟩ 5 ⟨2020, 1, 1⟩ (some ⟨2029, 7, 31⟩) = .nein ∧
    saldoTrifft .voll ⟨2029, 6, 30⟩ 5 ⟨2020, 1, 1⟩ (some ⟨2029, 8, 5⟩) = .ja ∧
    saldoTrifft .voll ⟨2029, 6, 30⟩ 5 ⟨2029, 8, 1⟩ none = .ja ∧
    saldoTrifft .voll ⟨2029, 6, 30⟩ 5 ⟨2029, 8, 6⟩ none = .nein ∧
    saldoTrifft .voll ⟨2029, 6, 30⟩ 5 ⟨2029, 8, 5⟩ none = .ja ∧
    saldoTrifft .teil ⟨2029, 6, 30⟩ 5 ⟨2020, 1, 1⟩ none = .offen := by decide +kernel

/-- § 21 Abs 4 Satz 1 und 2: Der Monatserste, an dem der Anteil ohne Jahrespauschale fällig wird: der erste 1., der
    mindestens drei Tage nach dem Nachweis (`nachweis`, mit Rechnungsbelegen) und nicht vor der Fälligkeit beim
    Vermieter (`kostenFaellig`) liegt. `none`: außerhalb der Vollanwendung, oder wenn die Kosten beim Nachweis nach
    `geltendOhnePauschale` verfallen sind oder die Rechtzeitigkeit offen ist.
    * @key 10002531/p21/abs4/satz1
    * @key 10002531/p21/abs4/satz2 -/
def einzelFaelligAm (bereich : Bereich) (kostenFaellig nachweis : Datum)
    (k : Fristende.Fristkalender := Fristende.argKalender) : Option Datum :=
  if gilt bereich .gemeinschaftsanlagen24 != some true || geltendOhnePauschale bereich kostenFaellig nachweis k != .ja then none
  else
    let frueh := Datum.ofTag (nachweis.toTag + 3)
    let ab := if Datum.le kostenFaellig frueh then frueh else kostenFaellig
    some (if ab.tag == 1 then ab else (Datum.plusMonate ⟨ab.jahr, ab.monat, 1⟩ 1))

/-- **Befund (Grenztage):** Nachweis am 28. April 2029: fällig am 1. Mai; am 29. April: erst am 1. Juni; Kosten, die dem
    Vermieter erst am 2. Mai fällig werden, ebenfalls am 1. Juni. -/
theorem einzelverrechnung_grenztage :
    einzelFaelligAm .voll ⟨2029, 4, 1⟩ ⟨2029, 4, 28⟩ = some ⟨2029, 5, 1⟩ ∧
    einzelFaelligAm .voll ⟨2029, 4, 1⟩ ⟨2029, 4, 29⟩ = some ⟨2029, 6, 1⟩ ∧
    einzelFaelligAm .voll ⟨2029, 5, 2⟩ ⟨2029, 4, 28⟩ = some ⟨2029, 6, 1⟩ ∧
    einzelFaelligAm .teil ⟨2029, 4, 1⟩ ⟨2029, 4, 28⟩ = none ∧
    einzelFaelligAm .voll ⟨2027, 1, 10⟩ ⟨2029, 4, 28⟩ = none ∧
    einzelFaelligAm .voll ⟨2028, 4, 28⟩ ⟨2029, 4, 28⟩ = some ⟨2029, 5, 1⟩ ∧
    einzelFaelligAm .voll ⟨2028, 4, 27⟩ ⟨2029, 4, 28⟩ = none := by decide +kernel

end AustrianLawLean.MRG.Gemeinschaftsanlagen
