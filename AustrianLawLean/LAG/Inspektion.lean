import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Land- und Forstwirtschaftsinspektion (§§ 256 bis 265 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 256 (`NOR40232875`), § 257 (`NOR40264618`), § 258 (`NOR40232877`), § 259 (`NOR40232878`), § 260 (`NOR40232879`), § 261 (`NOR40232880`), § 262 (`NOR40232881`), § 263 (`NOR40232882`), § 264 (`NOR40232883`), § 265 (`NOR40232884`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). § 257 Abs 6 (Telearbeit) seit 1. Jänner 2025 (§ 430 Abs 14); davor ist das Ergebnis dazu offen.

Zitate:
* **§ 256 Abs 3 Satz 1:** „Die Bestellung von verantwortlichen Beauftragten gemäß § 9 Abs. 2 und 3 VStG für die Einhaltung von Arbeitnehmerschutzvorschriften und für die Einhaltung dieses Bundesgesetzes wird erst rechtswirksam, nachdem der zuständigen Land- und Forstarbeitsinspektion eine schriftliche Mitteilung über die Bestellung samt einem Nachweis der Zustimmung der bzw. des Bestellten eingelangt ist.“
* **§ 260 Abs 1 Satz 2:** „Wenn diesem Auftrag nicht innerhalb der festgelegten oder erstreckten Frist entsprochen wird, hat die Land- und Forstwirtschaftsinspektion die Anzeige an die zuständige Bezirksverwaltungsbehörde zu erstatten, falls die Anzeige nicht bereits anlässlich der Feststellung der Übertretung erstattet wurde.“
* **§ 263 Abs 2:** „… haben die Quelle jeder Beschwerde über bestehende Mängel oder über eine Verletzung der gesetzlichen Vorschriften als unbedingt vertraulich zu behandeln und dürfen weder den Arbeitgeberinnen und Arbeitgebern noch gemäß § 257 Abs. 3 beauftragten Personen andeuten, dass eine Besichtigung durch eine Beschwerde veranlasst worden ist.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 256 bis 265; VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 256 Abs 3 Satz 1: „der zuständigen Land- und Forstarbeitsinspektion“; § 256 Abs 1: „Land- und Forstwirtschaftsinspektionen“. Zwei Bezeichnungen für offenbar dieselbe Stelle. **Modell:** beide als dieselbe Stelle gelesen.

## Vergleich mit dem Arbeitsinspektionsgesetz 1993

Gleich: Bestellung verantwortlicher Beauftragter (§ 23 Abs 1 ArbIG), Betretungsverbot für Wohnungen bei Telearbeit (§ 4 Abs 10), vertrauliche Beschwerdequelle (§ 18 Abs 1), Unfallmeldung der Sicherheitsbehörden (§ 20 Abs 3), keine Anzeige bei geringfügigsten Maßabweichungen (§ 9 Abs 3a).
Abweichend: Das Andeutungsverbot nennt nur Arbeitgeberseite und beauftragte Personen, § 18 Abs 1 ArbIG auch „sonstigen Personen“; § 23 Abs 2 ArbIG (Arbeitnehmer als Beauftragte nur als leitende Angestellte) steht im LAG nicht; § 9 Abs 3 ArbIG (sofortige Anzeige bei schwerwiegender Übertretung) steht im LAG nicht, § 9 Abs 4 ArbIG verlangt ein beantragtes Strafausmaß, § 260 Abs 1 Satz 3 LAG erlaubt den Antrag nur; § 5 Abs 5 ArbIG trägt die Kosten auch dann dem Arbeitgeber auf, wenn er ohnedies zur Untersuchung verpflichtet war, § 259 Abs 4 LAG nur bei bestätigter Ansicht; § 8 Abs 3 ArbIG verlangt auch das Übersenden der Unterlagen, § 258 Abs 2 LAG nennt Vorlegen und Abschriften.

## Nicht modelliert

* `@nicht-modelliert 20011524/p256/abs1: Zuständigkeitsregel ohne Bedingung`
* `@nicht-modelliert 20011524/p256/abs2: Erstreckung der Überwachung auf Betriebe mit familieneigenen Arbeitskräften, ohne Rechtsfolge für Betroffene`
* `@nicht-modelliert 20011524/p257/abs1: Aufgabenbeschreibung („insbesondere“)`
* `@nicht-modelliert 20011524/p257/abs2: Einvernehmen mit Sozialversicherungsträgern, Behördenpflicht`
* `@nicht-modelliert 20011524/p257/abs5: jährlicher Bericht der Behörde`
* `@nicht-modelliert 20011524/p258/abs1: Auskunftspflicht ohne weitere Bedingung als den Wirkungsbereich`
* `@nicht-modelliert 20011524/p259/abs1: Beratung, Belehrung, Vermittlung ohne prüfbare Bedingung`
* `@nicht-modelliert 20011524/p259/abs2: Mängelmeldung durch Organe der Arbeitnehmerschaft`
* `@nicht-modelliert 20011524/p259/abs3: Probeentnahme und Anzeige bei Trinkwasser, Ermessen der Behörde`
* `@nicht-modelliert 20011524/p260/abs4: Bekanntgabe an Arbeitgeber und Betriebsrat`
* `@nicht-modelliert 20011524/p257/abs4/satz1: Gelegenheit für die Arbeitgeber-Interessenvertretung, Behördenpflicht`
* `@nicht-modelliert 20011524/p260/abs1/satz3: Antrag zum Strafausmaß ist nur erlaubt`
* `@nicht-modelliert 20011524/p265/abs4/satz1: Entsendung „nach Tunlichkeit“`
* `@nicht-modelliert 20011524/p265/abs4/satz2: Kostentragung der Sozialversicherung ohne Bedingung außer der Teilnahme`
* `@nicht-modelliert 20011524/p261: Gutachten und Beteiligung der Behörde in Verwaltungsverfahren`
* `@nicht-modelliert 20011524/p264/abs1: allgemeine Unterstützungspflicht`
* `@nicht-modelliert 20011524/p265/abs1: allgemeine Unterstützungspflicht`
* `@nicht-modelliert 20011524/p265/abs2: jährliches Verzeichnis zwischen Behörden`
* `@nicht-modelliert 20011524/p265/abs3: Bedachtnahme auf Zusammenarbeit`
* `@nicht-modelliert 20011524/p265/abs5: Antrag der Sozialversicherung, Organisation`
* `@nicht-modelliert 20011524/p265/abs6: Verschwiegenheit für Organe der Sozialversicherung wie § 263 Abs 1`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 256 bis 265 LAG (Land- und Forstwirtschaftsinspektion) | `lag_beauftragte_erst_mit_mitteilung`, `lag_quelle_vertraulich`, `lag_anzeige_nach_auftrag`

namespace AustrianLawLean.LAG.Inspektion

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 256 Abs 3: Ist die Bestellung verantwortlicher Beauftragter wirksam? Bei Bestellung auf Verlangen der Behörde (§ 9 Abs 2 VStG) gilt die Mitteilung nicht; dann sagt § 256 dazu nichts.
    @key 20011524/p256/abs3/satz1
    @key 20011524/p256/abs3/satz2 -/
def lag_bestellungWirksam (aufVerlangenDerBehoerde schriftlicheMitteilungEingelangt zustimmungNachgewiesen : Bool) : Wertung :=
  if aufVerlangenDerBehoerde then .offen
  else if schriftlicheMitteilungEingelangt && zustimmungNachgewiesen then .offen else .nein

/-- § 256 Abs 4: Wann ist der Widerruf oder das Ausscheiden eines verantwortlichen Beauftragten mitzuteilen? Unverzüglich und schriftlich; ‚unverzüglich‘ ist eine Wertung.
    @key 20011524/p256/abs4 -/
def lag_widerrufMitgeteilt (schriftlich : Bool) (unverzueglich : Wertung) : Wertung := (Wertung.ofBool schriftlich).und unverzueglich

/-- § 257 Abs 3 Satz 1: Ist das Betreten der genannten Räume (Aufenthaltsräume, Arbeitsstätten, bereitgestellte Wohnungen und Unterkünfte, Wohlfahrts- und Sanitäreinrichtungen) zu ermöglichen? `telearbeitsWohnung`: Wohnung eines Arbeitnehmers in Telearbeit.
    @key 20011524/p257/abs3/satz1
    @key 20011524/p257/abs6 -/
def lag_zutrittZuErmoeglichen (telearbeitsWohnung : Bool) (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2021, 7, 1⟩ then .offen
  else if telearbeitsWohnung then (if Datum.lt tag ⟨2025, 1, 1⟩ then .offen else .nein) else .ja

/-- Wer bei einer Besichtigung mitwirken oder informiert werden muss. -/
inductive Beiziehung where
  | betriebsraeteBeiziehen
  | arbeitnehmerInformieren
  deriving DecidableEq, Repr

/-- § 257 Abs 3 Satz 3: Ist die Mitwirkung an der Besichtigung erfüllt? Auf Verlangen nimmt die Arbeitgeberin selbst teil oder beauftragt eine ausreichend informierte Person; ohne Verlangen besteht keine Pflicht (Satz 2: sie darf beiwohnen).
    @key 20011524/p257/abs3/satz2
    @key 20011524/p257/abs3/satz3 -/
def lag_teilnahmeErfuellt (verlangt selbstAnwesend : Bool) (informiertePersonBeauftragt : Wertung) : Wertung :=
  if !verlangt || selbstAnwesend then .ja else informiertePersonBeauftragt

/-- § 257 Abs 3 Satz 4 und 5: Mit Betriebsräten werden diese beigezogen, sonst die Arbeitnehmer von der Anwesenheit informiert.
    @key 20011524/p257/abs3/satz4
    @key 20011524/p257/abs3/satz5 -/
def lag_beiziehung (betriebsraeteBestellt : Bool) : Beiziehung :=
  if betriebsraeteBestellt then .betriebsraeteBeiziehen else .arbeitnehmerInformieren

/-- § 257 Abs 4 Satz 2: Bekommt die Vertretung eine Kopie der Anzeige? Nur wenn sie an der Besichtigung teilgenommen hat.
    @key 20011524/p257/abs4/satz2 -/
def lag_anzeigenKopie (anzeigeErstattet teilgenommen : Bool) : Bool := anzeigeErstattet && teilgenommen

/-- Unterlagen des § 258 Abs 2. -/
inductive Unterlage where
  | arbeitnehmerverzeichnis
  | kollektivOderEinzelvertrag
  | lehrvertrag
  | lohnliste
  | urlaubsliste
  | betriebsvereinbarung
  | aehnlicheArbeitnehmerUnterlage
  | sonstige
  deriving DecidableEq, Repr

/-- § 258 Abs 2: Ist die Unterlage vorzulegen und das Anfertigen von Abschriften zu ermöglichen? Die genannten und ähnliche die Arbeitnehmer betreffende Unterlagen; zu anderen sagt Abs 2 nichts.
    @key 20011524/p258/abs2 -/
def lag_vorzulegen : Unterlage → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- § 259 Abs 4: Trägt die Arbeitgeberin die Kosten der Untersuchung? Für Proben nach Abs 3 Satz 1, wenn sich die Ansicht der Inspektion als richtig erweist; für andere Untersuchungen sagt Abs 4 nichts.
    @key 20011524/p259/abs4 -/
def lag_untersuchungskostenNachAbs4 (probeNachAbs3Satz1 : Bool) (ansichtBestaetigt : Wertung) : Wertung :=
  if probeNachAbs3Satz1 then ansichtBestaetigt else .offen

/-- Folge einer festgestellten Übertretung. -/
inductive Folge where
  /-- Zuerst der Auftrag, binnen angemessener Frist den Zustand herzustellen. -/
  | auftrag
  /-- Anzeige an die Bezirksverwaltungsbehörde. -/
  | anzeige
  /-- Keine Anzeige: geringfügigste Abweichung von technischen Maßen. -/
  | keineAnzeige
  /-- Anzeige schon bei der Feststellung erstattet. -/
  | bereitsAngezeigt
  deriving DecidableEq, Repr

/-- § 260 Abs 1: Nächster Schritt nach der Feststellung. `fristVersaeumt`: die festgelegte oder erstreckte Frist ist ohne Erfüllung abgelaufen. `geringfuegigstesMass`: arbeitsstättenbezogene Vorschrift oder Verfügung mit geringfügigster Abweichung von technischen Maßen; Satz 4 schließt nur die Anzeige aus, nicht den Auftrag.
    @key 20011524/p260/abs1/satz1
    @key 20011524/p260/abs1/satz2
    @key 20011524/p260/abs1/satz4 -/
def lag_naechsterSchritt (geringfuegigstesMass bereitsAngezeigt fristVersaeumt : Bool) : Folge :=
  if !fristVersaeumt then .auftrag
  else if geringfuegigstesMass then .keineAnzeige
  else if bereitsAngezeigt then .bereitsAngezeigt else .anzeige

/-- § 260 Abs 2: Ist bei der Bezirksverwaltungsbehörde eine Verfügung zu beantragen? Wenn Vorkehrungen erforderlich sind und die gesetzlichen Voraussetzungen für eine behördliche Verfügung gegeben sind, außer die Arbeitgeberseite folgt dem Auftrag, Abhilfe zu schaffen.
    @key 20011524/p260/abs2 -/
def lag_verfuegungBeantragen (vorkehrungenErforderlich voraussetzungenGegeben : Wertung) (auftragBefolgt : Bool) : Wertung :=
  if auftragBefolgt then .nein else vorkehrungenErforderlich.und voraussetzungenGegeben

/-- § 260 Abs 3: Muss die Inspektion bei der Besichtigung selbst verfügen? Wenn der Schutz sofortige Abhilfe erfordert.
    @key 20011524/p260/abs3/satz1
    @key 20011524/p260/abs3/satz2 -/
def lag_sofortverfuegung (beiBesichtigung : Bool) (sofortigeAbhilfeNoetig : Wertung) : Wertung :=
  if beiBesichtigung then sofortigeAbhilfeNoetig else .offen

/-- § 260 Abs 5 Satz 2: Ist der Inspektion vor der Entscheidung Gelegenheit zur Stellungnahme zu geben? Wenn das Verfahren eingestellt oder eine niedrigere als die beantragte Strafe verhängt werden soll. Satz 1 (Verfahren binnen zwei Wochen) und Satz 3 (Zustellung) sind reine Behördenpflichten.
    @key 20011524/p260/abs5/satz2
    @nicht-modelliert 20011524/p260/abs5/satz1: Verfahrensfrist der Behörde
    @nicht-modelliert 20011524/p260/abs5/satz3: Zustellung an die Inspektion -/
def lag_stellungnahmeEinraeumen (einstellen niedrigereStrafe : Bool) : Bool := einstellen || niedrigereStrafe

/-- § 262: Steht der Inspektion gegen den Bescheid die Beschwerde zu (in den Fällen der §§ 260 Abs 5 und 261)? Bei Abweichung von ihrem Antrag oder ihrer Äußerung oder wenn sie nicht gehört wurde; sonst sagt § 262 nichts.
    @key 20011524/p262 -/
def lag_beschwerdeDerInspektion (fallDerParagraphen bescheidWeichtAb nichtGehoert : Bool) : Wertung :=
  if fallDerParagraphen && (bescheidWeichtAb || nichtGehoert) then .ja else .offen

/-- Empfänger eines Hinweises, dass eine Besichtigung auf einer Beschwerde beruht. -/
inductive Empfaenger where
  | arbeitgeberin
  | beauftragtePerson
  | andere
  deriving DecidableEq, Repr

/-- § 263 Abs 2: Ist es den Organen untersagt, anzudeuten, dass eine Beschwerde der Anlass war? Gegenüber Arbeitgeberseite und beauftragten Personen ja; zu anderen Personen sagt § 263 nichts (die Quelle bleibt vertraulich).
    @key 20011524/p263/abs2 -/
def lag_andeutungUntersagt : Empfaenger → Wertung
  | .arbeitgeberin => .ja
  | .beauftragtePerson => .ja
  | .andere => .offen

/-- § 263 Abs 1: Unterliegt eine Information der strengsten Verschwiegenheit? Geschäfts- und Betriebsgeheimnisse, die bei der Dienstausübung bekannt wurden.
    @key 20011524/p263/abs1 -/
def lag_verschwiegen (geschaeftsOderBetriebsgeheimnis beiDienstausuebungBekannt : Bool) : Wertung :=
  if geschaeftsOderBetriebsgeheimnis && beiDienstausuebungBekannt then .ja else .offen

/-- § 264 Abs 2: Müssen die Sicherheitsbehörden den Arbeitsunfall unverzüglich der Inspektion melden? Bei Tod oder erheblicher Verletzung in Betriebs- oder Arbeitsstätten, sobald er ihnen bekannt ist.
    @key 20011524/p264/abs2 -/
def lag_unfallMeldung (bekannt getoetet inBetriebsOderArbeitsstaette : Bool) (erheblichVerletzt : Wertung) : Wertung :=
  if !bekannt || !inBetriebsOderArbeitsstaette then .offen
  else if getoetet then .ja else erheblichVerletzt

/-! ## Sätze -/

/-- Die Bestellung wirkt nicht ohne Mitteilung und Zustimmungsnachweis. -/
theorem lag_beauftragte_erst_mit_mitteilung :
    lag_bestellungWirksam false false true = .nein ∧ lag_bestellungWirksam false true false = .nein ∧
    lag_bestellungWirksam false true true = .offen ∧ lag_bestellungWirksam true false false = .offen ∧
    lag_widerrufMitgeteilt true .ja = .ja ∧ lag_widerrufMitgeteilt false .ja = .nein ∧
    lag_widerrufMitgeteilt true .nein = .nein := by decide

/-- Zutritt besteht zu Betriebsräumen, nicht zu Wohnungen in Telearbeit (seit 2025). -/
theorem lag_zutritt_telearbeit :
    lag_zutrittZuErmoeglichen false ⟨2027, 1, 1⟩ = .ja ∧ lag_zutrittZuErmoeglichen true ⟨2027, 1, 1⟩ = .nein ∧
    lag_zutrittZuErmoeglichen true ⟨2025, 1, 1⟩ = .nein ∧ lag_zutrittZuErmoeglichen true ⟨2024, 12, 31⟩ = .offen ∧
    lag_zutrittZuErmoeglichen false ⟨2021, 7, 1⟩ = .ja ∧ lag_zutrittZuErmoeglichen false ⟨2021, 6, 30⟩ = .offen := by decide

/-- Besichtigung: wer dabei ist. -/
theorem lag_besichtigung_beteiligte :
    lag_teilnahmeErfuellt false false .nein = .ja ∧ lag_teilnahmeErfuellt true true .nein = .ja ∧
    lag_teilnahmeErfuellt true false .ja = .ja ∧ lag_teilnahmeErfuellt true false .nein = .nein ∧
    lag_beiziehung true = .betriebsraeteBeiziehen ∧ lag_beiziehung false = .arbeitnehmerInformieren ∧
    lag_anzeigenKopie true true = true ∧ lag_anzeigenKopie true false = false ∧ lag_anzeigenKopie false true = false := by decide

/-- Vorzulegen sind die Arbeitnehmerunterlagen; bei sonstigen sagt § 258 nichts. -/
theorem lag_unterlagen_vorlegen :
    lag_vorzulegen .lohnliste = .ja ∧ lag_vorzulegen .lehrvertrag = .ja ∧ lag_vorzulegen .aehnlicheArbeitnehmerUnterlage = .ja ∧
    lag_vorzulegen .sonstige = .offen ∧ lag_untersuchungskostenNachAbs4 true .ja = .ja ∧
    lag_untersuchungskostenNachAbs4 true .nein = .nein ∧ lag_untersuchungskostenNachAbs4 false .ja = .offen := by decide

/-- Erst der Auftrag, bei versäumter Frist die Anzeige; bei geringfügigsten Maßabweichungen keine. -/
theorem lag_anzeige_nach_auftrag :
    lag_naechsterSchritt false false false = .auftrag ∧ lag_naechsterSchritt false false true = .anzeige ∧
    lag_naechsterSchritt true false true = .keineAnzeige ∧ lag_naechsterSchritt false true true = .bereitsAngezeigt ∧
    lag_naechsterSchritt true false false = .auftrag ∧ lag_naechsterSchritt false true false = .auftrag ∧
    lag_naechsterSchritt true true true = .keineAnzeige := by decide

/-- Verfügungen: Antrag, Sofortverfügung, Stellungnahme und Beschwerde. -/
theorem lag_verfuegungen :
    lag_verfuegungBeantragen .ja .ja false = .ja ∧ lag_verfuegungBeantragen .ja .ja true = .nein ∧
    lag_verfuegungBeantragen .ja .nein false = .nein ∧ lag_verfuegungBeantragen .offen .ja false = .offen ∧
    lag_sofortverfuegung true .ja = .ja ∧ lag_sofortverfuegung true .nein = .nein ∧ lag_sofortverfuegung false .ja = .offen ∧
    lag_stellungnahmeEinraeumen true false = true ∧ lag_stellungnahmeEinraeumen false true = true ∧
    lag_stellungnahmeEinraeumen false false = false ∧ lag_beschwerdeDerInspektion true true false = .ja ∧
    lag_beschwerdeDerInspektion true false true = .ja ∧ lag_beschwerdeDerInspektion false true true = .offen ∧
    lag_beschwerdeDerInspektion true false false = .offen := by decide

/-- Die Beschwerdequelle bleibt gegenüber dem Betrieb vertraulich. -/
theorem lag_quelle_vertraulich :
    lag_andeutungUntersagt .arbeitgeberin = .ja ∧ lag_andeutungUntersagt .beauftragtePerson = .ja ∧
    lag_andeutungUntersagt .andere = .offen ∧ lag_verschwiegen true true = .ja ∧ lag_verschwiegen true false = .offen ∧
    lag_verschwiegen false true = .offen := by decide

/-- Meldung schwerer Arbeitsunfälle. -/
theorem lag_unfall_meldung :
    lag_unfallMeldung true true true .nein = .ja ∧ lag_unfallMeldung true false true .ja = .ja ∧
    lag_unfallMeldung true false true .nein = .nein ∧ lag_unfallMeldung false true true .ja = .offen ∧
    lag_unfallMeldung true true false .ja = .offen := by decide

end AustrianLawLean.LAG.Inspektion
