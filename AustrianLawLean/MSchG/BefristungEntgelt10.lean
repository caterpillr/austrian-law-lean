import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Schutzfristen

/-!
# Mutterschutzgesetz 1979: Befristung, Entgelt, Pflichten rund um die Schwangerschaft (§§ 3 Abs 5 bis 8, 10 Abs 4 und 5, 10a, 11, 13, 14)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 3 (`NOR40262510`), § 10 (`NOR40178133`), § 10a (`NOR12099217`), § 11 (`NOR40052554`), § 13 (`NOR12117700`),
§ 14 (`NOR40262511`) (in Kraft seit 5. 7. 2024).

Zitate:
* **§ 3 Abs 5 bis 8 MSchG (Auszug):** „Allfällige Kosten für einen weiteren Nachweis der Schwangerschaft und des voraussichtlichen Zeitpunktes der Entbindung, der vom Dienstgeber verlangt wird, hat der Dienstgeber zu tragen.“ „Der Dienstgeber ist verpflichtet, unverzüglich nach Kenntnis von der Schwangerschaft einer Dienstnehmerin (Heimarbeiterin) oder, wenn er eine ärztliche Bescheinigung darüber verlangt hat (Abs. 4), unverzüglich nach Vorlage dieser Bescheinigung dem zuständigen Arbeitsinspektorat schriftlich Mitteilung zu machen.“ „Eine Abschrift der Meldung an die Arbeitsinspektion oder die sonst zuständige Behörde ist der Dienstnehmerin (Heimarbeiterin) vom Dienstgeber zu übergeben.“ „Ist die werdende Mutter durch notwendige schwangerschaftsbedingte Vorsorgeuntersuchungen, insbesondere solche nach der Mutter-Kind-Paß-Verordnung, BGBl. II Nr. 470/2001, die außerhalb der Arbeitszeit nicht möglich oder nicht zumutbar sind, an der Dienstleistung verhindert, hat sie Anspruch auf Fortzahlung des Entgelts.“
* **§ 10 Abs 4 MSchG:** „Bei Inanspruchnahme einer Karenz im zweiten Lebensjahr des Kindes oder bei Teilzeitbeschäftigung im zweiten, dritten und vierten Lebensjahr des Kindes kann das Gericht die Zustimmung zur Kündigung, wenn die Klage auf Zustimmung zur Kündigung nach Ablauf des ersten Lebensjahres des Kindes gestellt wurde, auch dann erteilen, wenn der Dienstgeber den Nachweis erbringt, dass die Kündigung durch Umstände, die in der Person der Dienstnehmerin gelegen sind und die betrieblichen Interessen nachteilig berühren oder durch betriebliche Erfordernisse, die einer Weiterbeschäftigung der Dienstnehmerin entgegenstehen, begründet ist und die Aufrechterhaltung des Dienstverhältnisses dem Dienstgeber unzumutbar ist.“
* **§ 10 Abs 5 Satz 1 bis 3 MSchG:** „Wurde einer Dienstnehmerin wegen Stilllegung des Betriebes gekündigt (Abs. 3) und nimmt dieser Betrieb bis zum Ablauf von vier Monaten nach der Entbindung der Dienstnehmerin seine Tätigkeit wieder auf, so ist die seinerzeitige Kündigung als rechtsunwirksam anzusehen, wenn die Dienstnehmerin dies beim Dienstgeber beantragt. Ein solcher Antrag muss innerhalb von zwei Monaten nach Wiederaufnahme der Tätigkeit des Betriebes gestellt werden. Mit der Antragstellung hat sich die Dienstnehmerin beim Dienstgeber zur Wiederaufnahme der Arbeit zu melden.“
* **§ 10a MSchG:** „Der Ablauf eines auf bestimmte Zeit abgeschlossenen Dienstverhältnisses wird von der Meldung der Schwangerschaft bis zu dem Beginn des Beschäftigungsverbots nach § 3 Abs. 1 oder dem Beginn eines auf Dauer ausgesprochenen Beschäftigungsverbots nach § 3 Abs. 3 gehemmt, es sei denn, daß die Befristung aus sachlich gerechtfertigten Gründen erfolgt oder gesetzlich vorgesehen ist.“ „Eine sachliche Rechtfertigung der Befristung liegt vor, wenn diese im Interesse der Dienstnehmerin liegt, oder wenn das Dienstverhältnis für die Dauer der Vertretung an der Arbeitsleistung verhinderter Dienstnehmer, zu Ausbildungszwecken, für die Zeit der Saison oder zur Erprobung abgeschlossen wurde, wenn aufgrund der in der vorgesehenen Verwendung erforderlichen Qualifikation eine längere Erprobung als die gesetzliche oder kollektivvertragliche Probezeit notwendig ist.“ „Wird der Ablauf des Arbeitsverhältnisses gemäß Abs. 1 gehemmt, so besteht bei einem Beschäftigungsverbot gemäß den §§ 4 oder 6 Anspruch auf Wochengeld gemäß den Bestimmungen des ASVG.“
* **§ 11 MSchG:** „Der Ablauf der Beschäftigungsbewilligung, der Arbeitserlaubnis oder des Befreiungsscheines (nach dem Ausländerbeschäftigungsgesetz, BGBl. Nr. 218/1975) einer Ausländerin wird im Falle der Schwangerschaft und der Entbindung bis zu dem Zeitpunkt gehemmt, in dem ihr Dienstverhältnis nach den §§ 10 Abs. 1, 3 und 4, 10a Abs. 1, 15 Abs. 4, 15a Abs. 5, 15d Abs. 1 erster Satz in Verbindung mit Abs. 5 und § 15n Abs. 1 und den dafür sonst geltenden gesetzlichen oder vertraglichen Bestimmungen rechtsgültig beendet werden kann.“
* **§ 13 MSchG:** „Im gerichtlichen Verfahren nach den §§ 10 Abs. 3 und 4, 12 und 22 sowie im Verwaltungsverfahren nach § 4 Abs. 2 Z 9, Abs. 4 und 5, § 4a Abs. 3, § 5 Abs. 4, § 6 Abs. 3, § 7 Abs. 3 und § 9 Abs. 3 ist die Dienstnehmerin Partei.“
* **§ 14 Abs 1 MSchG:** „Macht die Anwendung des § 2b, des § 4, des § 4a, des § 5 Abs. 3 und 4 oder des § 6, soweit § 10a Abs. 3 nicht anderes bestimmt, eine Änderung der Beschäftigung im Betrieb erforderlich, so hat die Dienstnehmerin Anspruch auf das Entgelt, das dem Durchschnittsverdienst gleichkommt, den sie während der letzten 13 Wochen des Dienstverhältnisses vor dieser Änderung bezogen hat.“ „Fallen in diesen Zeitraum Zeiten, während derer die Dienstnehmerin infolge Erkrankung oder Kurzarbeit nicht das volle Entgelt bezogen hat, so verlängert sich der Zeitraum von dreizehn Wochen um diese Zeiten; diese Zeiten bleiben bei der Berechnung des Durchschnittsverdienstes außer Betracht.“ „Die vorstehende Regelung gilt auch, wenn sich durch die Änderung der Beschäftigung der Dienstnehmerin eine Verkürzung der Arbeitszeit ergibt, mit der Maßgabe, daß der Berechnung des Entgelts die Arbeitszeit zugrunde zu legen ist, die für die Dienstnehmerin ohne Änderung der Beschäftigung gelten würde.“ „Bei Saisonarbeit in einer im § 4 Abs. 2 Z 9 bezeichneten Art ist der Durchschnittsverdienst der letzten dreizehn Wochen nur für die Zeit weiterzugewähren, während der solche Arbeiten im Betrieb verrichtet werden; für die übrige Zeit ist das Entgelt weiterzugewähren, das die Dienstnehmerin ohne Vorliegen der Schwangerschaft erhalten hätte.“
* **§ 14 Abs 2 bis 4 MSchG:** „Dienstnehmerinnen, die gemäß § 3 Abs. 3 nicht beschäftigt werden dürfen, und Dienstnehmerinnen, für die auf Grund des § 2b, des § 4, des § 4a, des § 5 Abs. 3 und 4 oder des § 6 keine Beschäftigungsmöglichkeit im Betrieb besteht, haben Anspruch auf ein Entgelt, für dessen Berechnung Abs. 1 mit der Maßgabe anzuwenden ist, dass im Falle des § 3 Abs. 3 der Durchschnittsverdienst nach den letzten 13 Wochen vor Eintritt des Beschäftigungsverbotes zu berechnen ist.“ „Der Anspruch nach Abs. 1 und 2 besteht nicht für Zeiten, während derer Wochengeld, Sonderwochengeld oder Krankengeld nach dem Allgemeinen Sozialversicherungsgesetz bezogen werden kann; ein Anspruch auf einen Zuschuß des Dienstgebers zum Krankengeld wird hiedurch nicht berührt.“ „Die Dienstnehmerin behält den Anspruch auf sonstige, insbesondere einmalige Bezüge im Sinne des § 67 Abs. 1 des Einkommensteuergesetzes 1988, BGBl. Nr. 400, in den Kalenderjahren, in die Zeiten des Bezuges von Wochengeld oder Sonderwochengeld nach dem Allgemeinen Sozialversicherungsgesetz fallen, in dem Ausmaß, das dem Teil des Kalenderjahres entspricht, in den keine derartigen Zeiten fallen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Frühere Fassungen (§ 40 Abs 34 MSchG, `NOR40274676`):** § 14 Abs 3 und 4 in der Fassung BGBl. I Nr. 64/2024 (mit dem
Sonderwochengeld) gelten seit dem Tag nach der Kundmachung. Für frühere Tage rechnet das Modell § 14 nicht (`none`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim Gericht `Justiz` in den Rechtssätzen: `"MuttSchG §10a"` (9 Treffer), `§11`
(1 Treffer), `§13` (0 Treffer), `§14` (21 Treffer), dazu `"MSchG 1979 §10a"`, `§11`, `§13`, `§14` (je 0 Treffer). `VfGH`: `"MutterschutzG §14"` (3 Treffer). `VwGH`:
`"MSchG 1979 §14"` (17 Treffer), `§10a` (0 Treffer). Nur die
unten zitierten Rechtssätze sind gelesen und herangezogen.

* **VfGH G95/2024** (ECLI:AT:VFGH:2024:G95.2024): Ein Antrag gegen die Entgeltfortzahlung für Stillende wurde abgelehnt:
  Es sei »nicht ersichtlich, dass der Gesetzgeber bei der mit dem Beschäftigungsverbot für stillende Mütter verbundenen Weiterzahlung des Arbeitsentgeltes gemäß §14 Abs2 iVm §4a Abs2 MSchG die Grenzen des ihm zustehenden Gestaltungsspielraumes überschritten hätte.«
* **VfGH G166/2017** (ECLI:AT:VFGH:2017:G166.2017) und **G160/2016** (ECLI:AT:VFGH:2016:G160.2016): Anträge von Dienstgebern gegen
  Freistellung und Entgeltfortzahlung wurden nicht in der Sache entschieden; bei G160/2016 schloss der Bezug von Wochengeld
  den Anspruch nach § 14 Abs 3 aus.
* **VwGH 2009/12/0187** (ECLI:AT:VWGH:2010:2009120187.X02): »Die Vorschrift des § 14 Abs 1 Mutterschutzgesetzes kann nicht auf Verdiensteinbußen einer schwangeren Dienstnehmerin angewendet werden, die dadurch eintreten, dass sie keine Überstunden mehr leisten darf. Das gilt auch für Überstunden zur Nachtzeit.«
* **OGH RS0113734** (8ObA316/99z u. a., ECLI:AT:OGH0002:2000:RS0113734): »Zweck des § 10a MuttSchG ist die Verhinderung der Umgehung des Mutterschutzgesetzes.«
* **OGH RS0115025** (9ObA326/00g u. a., ECLI:AT:OGH0002:2001:RS0115025): »Der Arbeitgeber hat zu beweisen, dass die Befristung sachlich gerechtfertigt ist.«
* **OGH RS0134752** (8ObA85/23t, ECLI:AT:OGH0002:2024:RS0134752): »Die bloße Tatsache, dass die Befristung gerechtfertigt ist, weil die Verwendung eine längere Erprobung erfordert, reicht damit nicht aus.«
* **OGH RS0121663** (8ObA76/06v u. a., ECLI:AT:OGH0002:2006:RS0121663): »Auf befristete Dienstverhältnisse nach § 10a MuttSchG ist § 10 Abs 2 MuttSchG analog anzuwenden«.
* **OGH RS0081565** (8ObA288/95 u. a., ECLI:AT:OGH0002:1996:RS0081565): »Auch das Vorliegen einer zeitlich begrenzten, genau definierten, in ihrem Umfang über die üblichen Produktionsschwankungen hinausgehenden Mehrarbeit stellt eine sachliche Rechtfertigung für die Befristung eines Dienstverhältnisses dar.«
* **OGH RS0113372** (9ObA274/99f, ECLI:AT:OGH0002:2000:RS0113372): »Bei Arbeitnehmerinnen verlängert sich die Geltungsdauer der Beschäftigungsbewilligung für die Dauer des besonderen Kündigungsschutzes nach § 10 MuttSchG; die Verlängerung tritt kraft Gesetzes ein.«
* **OGH RS0070949** (8ObA233/95 u. a., ECLI:AT:OGH0002:1995:RS0070949): »Unter Durchschnittsverdienst sind alle Lohnbestandteile, also der Normallohn (Gehalt) einschließlich aller Zulagen und Zuschläge zu verstehen. Nicht umfaßt von der Weiterzahlungspflicht des Dienstgebers ist das Entgelt für die Leistung von Überstunden.«
* **OGH RS0070937** (4Ob81/74 u. a., ECLI:AT:OGH0002:1975:RS0070937): »Die Aufzählung jener Vorschriften, deren Anwendung eine Änderung der Beschäftigung im Betrieb erforderlich machen, ist taxativ (insbesondere seit November BGBl 1974/178).«

## Spannungen

### Die sachliche Rechtfertigung ist nicht auf die Aufzählung beschränkt
**Art:** Ergänzung

**Wortlaut:** § 10a Abs 2 MSchG: ‚Eine sachliche Rechtfertigung der Befristung liegt vor, wenn …‘ (`NOR12099217`).

**Rechtsprechung:** OGH RS0081565 nimmt eine sachliche Rechtfertigung auch für eine genau definierte vorübergehende Mehrarbeit
an, die in der Aufzählung nicht vorkommt.

**Modell:** Andere Gründe sind eine Wertung; die vorübergehende Mehrarbeit zählt als Rechtfertigung.

**Wortlautfragen:**

* § 10a Abs 1 hemmt den Ablauf ‚bis zu dem Beginn des Beschäftigungsverbots‘. Das Modell nennt diesen Beginn; ob der Vertrag an
  diesem Tag oder am Vortag endet, ist nicht entschieden.
* § 10a Abs 2: Der letzte Halbsatz über die längere Erprobung steht hinter der ganzen Aufzählung. Das Modell bezieht ihn
  (mit RS0134752) nur auf die Erprobung.

## Befunde

* **Befristung (`mschg_befristung_bis_verbot`):** Läuft der befristete Vertrag nach der Meldung und vor dem Verbot aus, ist
  der Ablauf bis zum Beginn des Verbots gehemmt, außer die Befristung ist gerechtfertigt oder gesetzlich vorgesehen.
* **Probezeit (`mschg_erprobung_braucht_beides`):** Zur Erprobung rechtfertigt nur, wenn die Erprobung auch länger als die
  Probezeit sein muss.
* **Entgelt (`mschg_entgelt_nur_aufgezaehlt`):** Lohn nach § 14 gibt es nur bei den aufgezählten Gründen, und nicht, solange
  Wochengeld oder Krankengeld bezogen werden kann. Beamtinnen und Vertragsbedienstete mit eigenem Anspruch während der
  Freistellung mit Zeugnis bekommen ihn nicht (§ 22a).
* **Sonderzahlungen (`mschg_sonderzahlung_anteil`):** Sie werden um die Tage mit Wochengeld gekürzt.

**Lesart zur Antragsfrist (§ 10 Abs 5):** Der Antrag muss am letzten Tag beim Dienstgeber eingelangt sein; ein Ende am
freien Tag rückt (`Regel.zivilrecht`). **Gegenlesart:** ohne Verschiebung (`Regel.keine`). Die Regel ist ein Parameter.

**Beamtinnen und Vertragsbedienstete (§ 22a):** Wer wegen der Freistellung mit Zeugnis nicht arbeiten darf und in dieser
Zeit einen Anspruch nach § 13d GehG oder § 24b VBG hat, hat keinen Anspruch nach § 14
Abs 2. Was diese Bestimmungen geben (Durchschnittsbetrag bzw. Ergänzung zu den Leistungen der Sozialversicherung), rechnet
das Modul nicht.

**Annahmen:** Daten sind gültige Kalenderdaten. Der Durchschnitt wird aus der Summe ohne Ausfallzeiten und ohne
Überstundenentgelt (RS0070949) gebildet; Rundung: beide Lesarten.

## Nicht modelliert

* § 10a Abs 1 Satz 1 zum Beginn eines auf Dauer ausgesprochenen Verbots nach § 3 Abs 3: das Datum ist Eingabe.
* Unionsrecht (Richtlinie 92/85/EWG, EuGH zum Entgelt) ist nicht abgefragt: § 14 gewährt jedenfalls den Durchschnitt aller
  Lohnbestandteile außer Überstunden, das Modell braucht keine Aussage zum Mindeststandard.

@nicht-modelliert p3/abs6/satz2: Inhalt der Meldung an das Arbeitsinspektorat (Name, Alter, Tätigkeit, Arbeitsplatz, Termin); ohne Rechtsfolge im Gesetz.
@nicht-modelliert p3/abs6/satz3: Meldung an die nach § 35 Abs 1 zuständige Behörde, wenn der Betrieb nicht der Arbeitsinspektion unterliegt (Zuständigkeit).
@nicht-modelliert p3/abs6/satz5: Information der arbeitsmedizinischen Betreuung, wenn eingerichtet.
@nicht-modelliert p3/abs7: Anzeige des Beschäftigerwechsels bei Überlassung an das Arbeitsinspektorat.
@nicht-modelliert p10/abs5/satz4: Mitteilung eines Beschäftigungsverbots oder einer Karenz beim Antrag und spätere Arbeitsaufnahme (Folgepflichten ohne Rechtsfolge im Satz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 5 bis 8, 10 Abs 4 und 5, 10a, 11, 13, 14 MSchG 1979, OGH RS0113734, RS0115025, RS0134752, RS0121663, RS0081565, RS0113372, RS0070949, RS0070937 | `mschg_befristung_bis_verbot`, `mschg_erprobung_braucht_beides`, `mschg_entgelt_nur_aufgezaehlt`, `mschg_sonderzahlung_anteil`, `mschg_wiederaufnahme_fristen`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.BefristungEntgelt10

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.MSchG.Schutzfristen (Geburt beginnAchtwochenfrist)

/-! ## Pflichten rund um die Meldung (§ 3 Abs 5, 6 und 8) -/

/-- § 3 Abs 5: Wer trägt die Kosten eines weiteren Nachweises? Der Dienstgeber, wenn er ihn verlangt; sonst sagt der Satz
    nichts.
    @key p3/abs5 -/
def dienstgeberTraegtNachweiskosten (vomDienstgeberVerlangt : Bool) : Option Bool :=
  if vomDienstgeberVerlangt then some true else none

/-- § 3 Abs 6: Ab wann muss der Dienstgeber das Arbeitsinspektorat verständigen? Unverzüglich nach Kenntnis; hat er die
    Bescheinigung verlangt, unverzüglich nach deren Vorlage (`none`: noch nicht vorgelegt, also noch nicht fällig).
    @key p3/abs6/satz1 -/
def meldungFaelligAb (bescheinigungVerlangt : Bool) (kenntnis : Datum) (vorlage : Option Datum) : Option Datum :=
  if bescheinigungVerlangt then vorlage else some kenntnis

/-- § 3 Abs 6 Satz 4: Die Dienstnehmerin bekommt eine Abschrift. Offen ist die Pflicht, wenn gemeldet, aber keine
    Abschrift übergeben ist.
    @key p3/abs6/satz4 -/
def abschriftAusstehend (gemeldet abschriftUebergeben : Bool) : Bool := gemeldet && !abschriftUebergeben

/-- § 3 Abs 8: Entgeltfortzahlung bei Vorsorgeuntersuchungen: notwendig, schwangerschaftsbedingt und außerhalb der
    Arbeitszeit nicht möglich oder nicht zumutbar.
    @key p3/abs8 -/
def vorsorgeEntgelt (notwendigSchwangerschaftsbedingt ausserhalbUnmoeglich ausserhalbUnzumutbar : Bool) : Bool :=
  notwendigSchwangerschaftsbedingt && (ausserhalbUnmoeglich || ausserhalbUnzumutbar)

theorem mschg_pflichten :
    dienstgeberTraegtNachweiskosten true = some true ∧ dienstgeberTraegtNachweiskosten false = none ∧
    meldungFaelligAb false ⟨2026, 3, 1⟩ none = some ⟨2026, 3, 1⟩ ∧ meldungFaelligAb true ⟨2026, 3, 1⟩ none = none ∧
    meldungFaelligAb true ⟨2026, 3, 1⟩ (some ⟨2026, 3, 9⟩) = some ⟨2026, 3, 9⟩ ∧
    abschriftAusstehend true false = true ∧ abschriftAusstehend true true = false ∧ abschriftAusstehend false false = false ∧
    vorsorgeEntgelt true true false = true ∧ vorsorgeEntgelt true false true = true ∧
    vorsorgeEntgelt true false false = false ∧ vorsorgeEntgelt false true true = false := by decide

/-! ## Kündigung in Karenz und Teilzeit, Stilllegung (§ 10 Abs 4 und 5) -/

/-- § 10 Abs 4: Darf das Gericht auch aus diesen Gründen zustimmen? `karenzZweitesJahr` oder `teilzeitZweitesBisViertes`:
    die Inanspruchnahme; `klageNachErstemJahr`: die Klage wurde nach Ablauf des ersten Lebensjahres gestellt; `person`
    und `interessen`: Umstände in der Person, die betriebliche Interessen nachteilig berühren; `erfordernisse`:
    betriebliche Erfordernisse; `unzumutbar`: Aufrechterhaltung unzumutbar. `nein`: Abs 4 öffnet nichts (Abs 3 bleibt).
    @key p10/abs4 -/
def zustimmungNachAbs4 (karenzZweitesJahr teilzeitZweitesBisViertes klageNachErstemJahr : Bool)
    (person interessen erfordernisse unzumutbar : Wertung) : Wertung :=
  if !((karenzZweitesJahr || teilzeitZweitesBisViertes) && klageNachErstemJahr) then .nein
  else Wertung.und (Wertung.oder (Wertung.und person interessen) erfordernisse) unzumutbar

theorem mschg_abs4 :
    zustimmungNachAbs4 true false true .ja .ja .nein .ja = .ja ∧ zustimmungNachAbs4 false true true .nein .nein .ja .ja = .ja ∧
    zustimmungNachAbs4 true false false .ja .ja .ja .ja = .nein ∧ zustimmungNachAbs4 false false true .ja .ja .ja .ja = .nein ∧
    zustimmungNachAbs4 true false true .ja .nein .nein .ja = .nein ∧ zustimmungNachAbs4 true false true .ja .ja .ja .nein = .nein ∧
    zustimmungNachAbs4 true false true .nein .nein .offen .ja = .offen := by decide

/-- § 10 Abs 5: Macht der Antrag die Kündigung wegen Stilllegung unwirksam? Der Betrieb muss bis zum Ablauf von vier
    Monaten nach der Entbindung wieder aufnehmen (Zeitablauf, rückt nicht); der Antrag binnen zwei Monaten nach der
    Wiederaufnahme (`regel`: Verschiebung an einem freien Tag, Lesart im Dateikopf). Mit dem Antrag soll sie sich zur
    Arbeit melden (Satz 3); eine Folge der fehlenden Meldung nennt das Gesetz nicht, dann ist das Ergebnis `offen`, sofern
    nicht schon die Fristen fehlen. Freie Tage vor 2000 sind nicht belegt: bei einer früheren Wiederaufnahme ist die
    Antragsfrist `offen`. `none`: Antrag vor der Wiederaufnahme.
    @key p10/abs5/satz1, p10/abs5/satz2, p10/abs5/satz3 -/
def wiederaufnahmeAntrag (regel : Regel) (entbindung wiederaufnahme antrag : Datum) (meldetSich : Bool) : Option Wertung :=
  if Datum.lt antrag wiederaufnahme then none
  else if !(Datum.le wiederaufnahme (Datum.plusMonate entbindung 4)) then some .nein
  else
    let frist : Wertung :=
      if Datum.lt wiederaufnahme ⟨2000, 1, 1⟩ then .offen
      else (regel.ende (argKalender .offen) (Datum.plusMonate wiederaufnahme 2).toTag).rechtzeitig antrag.toTag
    some (if meldetSich then frist else Wertung.und frist .offen)

/-- Entbindung 1. 3. 2026, Wiederaufnahme 1. 7. 2026 (letzter Tag der vier Monate): Antrag bis 1. 9. 2026 (Dienstag).
    Wiederaufnahme 2. 7.: zu spät. Wiederaufnahme 8. 5.: die zwei Monate enden am Mittwoch 8. 7. Ohne Meldung zur Arbeit ist es
offen. Wiederaufnahme 2. 5.: das Ende 2. 7. ist ein Donnerstag; Wiederaufnahme 3. 5.: das Ende 3. 7. ist ein Freitag;
Wiederaufnahme 4. 5.: Samstag 4. 7., nach `Regel.zivilrecht` bis Montag 6. 7., ohne Verschiebung nicht. -/
theorem mschg_wiederaufnahme_fristen :
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ true = some .ja ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 7, 2⟩ ⟨2026, 7, 3⟩ true = some .nein ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 7, 8⟩ true = some .ja ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 7, 9⟩ true = some .nein ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 7, 8⟩ false = some .offen ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 7, 9⟩ false = some .nein ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 4⟩ ⟨2026, 7, 6⟩ true = some .ja ∧
    wiederaufnahmeAntrag .keine ⟨2026, 3, 1⟩ ⟨2026, 5, 4⟩ ⟨2026, 7, 6⟩ true = some .nein ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 5, 7⟩ true = none ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 3, 1⟩ ⟨2026, 5, 8⟩ ⟨2026, 5, 8⟩ true = some .ja := by
  decide +kernel

/-! ## Befristete Dienstverhältnisse (§ 10a) -/

/-- Womit die Befristung begründet wird. -/
inductive Grund where
  /-- Im Interesse der Dienstnehmerin. -/
  | interesseDerDienstnehmerin
  /-- Vertretung verhinderter Dienstnehmer. -/
  | vertretung
  /-- Ausbildungszwecke. -/
  | ausbildung
  /-- Zeit der Saison. -/
  | saison
  /-- Zur Erprobung: `alsErprobung`: aus der Vereinbarung geht der Zweck hervor; `laengerAlsProbezeit`: wegen der
      Qualifikation ist eine längere Erprobung als die Probezeit notwendig. -/
  | erprobung (alsErprobung : Bool) (laengerAlsProbezeit : Wertung)
  /-- Vorübergehende Mehrarbeit im Sinn von OGH RS0081565. -/
  | voruebergehendeMehrarbeit
  /-- Gesetzlich vorgesehene Befristung. -/
  | gesetzlich
  /-- Anderer Grund: die sachliche Rechtfertigung ist eine Wertung. -/
  | anderer (sachlich : Wertung)
  /-- Kein Grund. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 10a Abs 1 und 2: Ist die Befristung gerechtfertigt oder gesetzlich vorgesehen (dann keine Hemmung)? Das Fehlen des
    Zwecks ‚Erprobung‘ in der Vereinbarung allein schließt die Rechtfertigung aus (RS0134752); die längere Erprobung allein
    ebenso.
    @key p10a/abs2 -/
def gerechtfertigt : Grund → Wertung
  | .interesseDerDienstnehmerin | .vertretung | .ausbildung | .saison | .gesetzlich => .ja
  | .erprobung alsErprobung laenger => Wertung.und (Wertung.ofBool alsErprobung) laenger
  | .voruebergehendeMehrarbeit => .ja
  | .anderer s => s
  | .keiner => .nein

theorem mschg_erprobung_braucht_beides :
    gerechtfertigt (.erprobung true .ja) = .ja ∧ gerechtfertigt (.erprobung true .nein) = .nein ∧
    gerechtfertigt (.erprobung false .ja) = .nein ∧ gerechtfertigt (.erprobung true .offen) = .offen ∧
    gerechtfertigt (.anderer .offen) = .offen ∧ gerechtfertigt .keiner = .nein ∧
    gerechtfertigt .voruebergehendeMehrarbeit = .ja := by decide

/-- Wann ein befristetes Dienstverhältnis endet. -/
inductive Befristungsende where
  /-- Zum vereinbarten Ablauf. -/
  | vereinbart
  /-- Der Ablauf ist bis zu diesem Tag (Beginn des Beschäftigungsverbots) gehemmt. -/
  | gehemmtBis (tag : Datum)
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 10a Abs 1: `ablauf`: vereinbarter letzter Tag; `meldung`: Tag, an dem die Schwangerschaft dem Dienstgeber gemeldet
    wurde; `verbot`: Beginn des Beschäftigungsverbots (§ 3 Abs 1, oder eines dauernden nach § 3 Abs 3);
    `nachgeholt`: die Meldung nach dem Ablauf ist aus Gründen, die sie nicht zu vertreten hat, unterblieben und dann
    unverzüglich nachgeholt (RS0121663).
    @key p10a/abs1 -/
def ablaufFolge (grund : Grund) (ablauf meldung verbot : Datum) (nachgeholt : Wertung) : Befristungsende :=
  if !(Datum.lt ablauf verbot) then .vereinbart
  else
    let hemmbar := if Datum.le meldung ablauf then .ja else nachgeholt
    match Wertung.und hemmbar (Wertung.nicht (gerechtfertigt grund)) with
    | .ja => .gehemmtBis verbot
    | .nein => .vereinbart
    | .offen => .offen

/-- § 10a mit dem Beginn der Achtwochenfrist aus dem voraussichtlichen Entbindungstermin (`Schutzfristen`). -/
def ablaufBeiTermin (grund : Grund) (ablauf meldung termin : Datum) (nachgeholt : Wertung) : Befristungsende :=
  ablaufFolge grund ablauf meldung (beginnAchtwochenfrist ⟨termin, termin, false, 0⟩) nachgeholt

/-- Ein Vertrag bis 31. 3. 2027, Termin 1. 8. 2027 (Verbot ab 6. 6.): ohne Grund gehemmt; als Vertretung nicht; Meldung
    erst nach dem Ablauf ohne Entschuldigung nicht; Vertrag bis nach Beginn des Verbots: unberührt. -/
theorem mschg_befristung_bis_verbot :
    ablaufBeiTermin .keiner ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .gehemmtBis ⟨2027, 6, 6⟩ ∧
    ablaufBeiTermin .vertretung ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .vereinbart ∧
    ablaufBeiTermin .keiner ⟨2027, 3, 31⟩ ⟨2027, 4, 2⟩ ⟨2027, 8, 1⟩ .nein = .vereinbart ∧
    ablaufBeiTermin .keiner ⟨2027, 3, 31⟩ ⟨2027, 4, 2⟩ ⟨2027, 8, 1⟩ .ja = .gehemmtBis ⟨2027, 6, 6⟩ ∧
    ablaufBeiTermin .keiner ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 8, 1⟩ .nein = .gehemmtBis ⟨2027, 6, 6⟩ ∧
    ablaufBeiTermin .keiner ⟨2027, 6, 6⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .vereinbart ∧
    ablaufBeiTermin (.anderer .offen) ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .offen := by
  decide +kernel

/-- § 10a Abs 3: Wochengeld bei einem Beschäftigungsverbot nach § 4 oder § 6, wenn der Ablauf gehemmt ist (nach den
    Bestimmungen des ASVG). Sonst sagt Abs 3 nichts.
    @key p10a/abs3 -/
def wochengeldNachAbs3 (gehemmt verbotNach4Oder6 : Bool) : Option Bool :=
  if gehemmt && verbotNach4Oder6 then some true else none

/-! ## Ausländerinnen (§ 11) -/

/-- § 11: Bis wann ist die Bewilligung wirksam, wenn die Frau schwanger oder nach der Entbindung ist? Bis zum späteren
    Tag aus vereinbartem Ablauf und dem Tag, ab dem das Dienstverhältnis rechtsgültig beendet werden kann.
    @key p11/t1 -/
def bewilligungBis (schwangerOderEntbunden : Bool) (ablauf beendbarAb : Datum) : Datum :=
  if schwangerOderEntbunden && Datum.lt ablauf beendbarAb then beendbarAb else ablauf

theorem mschg_bewilligung :
    bewilligungBis true ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = ⟨2027, 9, 1⟩ ∧ bewilligungBis true ⟨2027, 9, 1⟩ ⟨2027, 1, 1⟩ = ⟨2027, 9, 1⟩ ∧
    bewilligungBis false ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = ⟨2027, 1, 1⟩ ∧ wochengeldNachAbs3 true true = some true ∧
    wochengeldNachAbs3 true false = none ∧ wochengeldNachAbs3 false true = none := by decide

/-! ## Parteistellung (§ 13) -/

/-- Die Verfahren, in denen die Dienstnehmerin Partei ist, und andere. -/
inductive Verfahren where
  | zustimmungZurKuendigung
  | zustimmungZurEntlassung
  | paragraph22
  | akkordUntersagung
  | zweifelOderEinzelfallNach4
  | zweifelNach4a
  | auftragNach5
  | bewilligungNachtarbeit
  | bewilligungSonntag
  | stillzeitVerteilung
  | anderes
  deriving DecidableEq, Repr

/-- § 13: Ist sie Partei? Für andere Verfahren sagt § 13 nichts.
    @key p13/t1 -/
def parteiNach13 : Verfahren → Option Bool
  | .anderes => none
  | _ => some true

theorem mschg_parteistellung :
    parteiNach13 .zustimmungZurKuendigung = some true ∧ parteiNach13 .bewilligungNachtarbeit = some true ∧
    parteiNach13 .akkordUntersagung = some true ∧ parteiNach13 .anderes = none := by decide

/-! ## Entgelt (§ 14) -/

/-- Der Grund für die Änderung oder das Fehlen der Beschäftigungsmöglichkeit. -/
inductive Anlass where
  | evaluierung2b
  | verbot4
  | verbot4a
  | verbot5Abs3Oder4
  | nacht6
  | freistellung3Abs3
  /-- Jeder andere Anlass, etwa §§ 7, 8, 9. -/
  | anderer
  deriving DecidableEq, Repr

/-- Was der Anlass im Betrieb bewirkt. -/
inductive Folge where
  | aenderung
  | keineMoeglichkeit
  deriving DecidableEq, Repr

/-- Ergebnis zum Entgelt nach § 14 Abs 1 bis 3. -/
inductive Entgelt where
  /-- Durchschnitt der letzten 13 Wochen vor der Änderung. -/
  | schnittVorAenderung
  /-- Durchschnitt der letzten 13 Wochen vor Eintritt des Beschäftigungsverbots (§ 3 Abs 3). -/
  | schnittVorVerbot
  /-- Kein Anspruch für Zeiten, in denen Wochengeld, Sonderwochengeld oder Krankengeld bezogen werden kann (Abs 3); ein
      Zuschuss zum Krankengeld bleibt. -/
  | ruhtSozialleistung
  /-- Der Anlass steht nicht in § 14 (die Aufzählung ist abschließend, RS0070937); andere Ansprüche bleiben. -/
  | nichtVonParagraph14
  /-- Kein Anspruch nach § 14 Abs 2, weil in dieser Zeit ein Anspruch nach § 13d GehG oder § 24b VBG besteht (§ 22a). -/
  | ruhtDienstrecht
  deriving DecidableEq, Repr

/-- § 22a: Ruht der Anspruch nach § 14 Abs 2? Nur bei Freistellung nach § 3 Abs 3 und einem Anspruch nach § 13d GehG
    oder § 24b VBG; `beamtinOderVertragsbedienstete`: gehört die Dienstnehmerin zum Kreis des § 22a? -/
def ruhtNach22a (beamtinOderVertragsbedienstete : Wertung) (freistellung3Abs3 anspruch13dOder24b : Bool) : Wertung :=
  if freistellung3Abs3 && anspruch13dOder24b then beamtinOderVertragsbedienstete else .nein

/-- Geltungsbeginn der Fassung des § 14. -/
def fassungSeit : Datum := ⟨2024, 7, 5⟩

/-- § 14 Abs 1 bis 3 mit § 22a: Welches Entgelt für diesen Tag? `dienstrechtsAnspruch`: sie ist Beamtin oder
    Vertragsbedienstete und hat für den Tag einen Anspruch nach § 13d GehG oder § 24b VBG (nur für die Freistellung nach
    § 3 Abs 3 von Belang). `none`: vor dem 5. 7. 2024 oder unmögliche Kombination (§ 3 Abs 3 ist ein Verbot der
    Beschäftigung, keine Änderung).
    @key p14/abs1/satz1, p14/abs2, p14/abs3 -/
def entgeltAnspruch (tag : Datum) (anlass : Anlass) (folge : Folge) (sozialleistungBeziehbar dienstrechtsAnspruch : Bool) :
    Option Entgelt :=
  if Datum.lt tag fassungSeit then none
  else match anlass, folge with
    | .anderer, _ => some .nichtVonParagraph14
    | .freistellung3Abs3, .aenderung => none
    | .freistellung3Abs3, .keineMoeglichkeit =>
      some (if sozialleistungBeziehbar then .ruhtSozialleistung
        else if ruhtNach22a .ja true dienstrechtsAnspruch = .ja then .ruhtDienstrecht else .schnittVorVerbot)
    | _, _ => some (if sozialleistungBeziehbar then .ruhtSozialleistung else .schnittVorAenderung)

theorem mschg_entgelt_nur_aufgezaehlt :
    entgeltAnspruch ⟨2026, 12, 27⟩ .verbot4 .aenderung false false = some .schnittVorAenderung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .evaluierung2b .keineMoeglichkeit false false = some .schnittVorAenderung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .freistellung3Abs3 .keineMoeglichkeit false false = some .schnittVorVerbot ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .nacht6 .aenderung true false = some .ruhtSozialleistung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .anderer .keineMoeglichkeit false false = some .nichtVonParagraph14 ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .freistellung3Abs3 .aenderung false false = none ∧
    entgeltAnspruch ⟨2024, 7, 4⟩ .verbot4 .aenderung false false = none ∧
    entgeltAnspruch ⟨2024, 7, 5⟩ .verbot4 .aenderung false false = some .schnittVorAenderung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .freistellung3Abs3 .keineMoeglichkeit false true = some .ruhtDienstrecht ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .verbot4 .keineMoeglichkeit false true = some .schnittVorAenderung := by decide

/-- § 14 Abs 1 Satz 2: Länge des Bemessungszeitraums in Tagen (13 Wochen plus die Tage mit nicht vollem Entgelt wegen
    Erkrankung oder Kurzarbeit).
    @key p14/abs1/satz2 -/
def zeitraumTage (ausfallTage : Nat) : Nat := 91 + ausfallTage

/-- Wochendurchschnitt in Cent aus der Summe ohne Ausfallzeiten und ohne Überstundenentgelt; abgerundet und aufgerundet. -/
def wochenschnitt (summeCent : Nat) : Nat × Nat := (summeCent / 13, (summeCent + 12) / 13)

theorem mschg_schnitt :
    zeitraumTage 0 = 91 ∧ zeitraumTage 14 = 105 ∧ wochenschnitt 650000 = (50000, 50000) ∧
    wochenschnitt 650001 = (50000, 50001) := by decide

/-- § 14 Abs 1 Satz 3: Stunden, die der Berechnung zugrunde liegen: bei Verkürzung durch die Änderung die ohne
    Änderung geltende Arbeitszeit.
    @key p14/abs1/satz3 -/
def basisStunden (verkuerzung : Bool) (stundenOhne stundenMit : Nat) : Nat := if verkuerzung then stundenOhne else stundenMit

theorem mschg_stunden_ohne_aenderung :
    basisStunden true 40 20 = 40 ∧ basisStunden false 40 40 = 40 ∧ basisStunden false 30 32 = 32 := by decide

/-- § 14 Abs 1 Satz 4: Bei Saisonarbeit nach der Art des § 4 Abs 2 Z 9: Durchschnitt nur, solange solche Arbeiten im
    Betrieb laufen, sonst das Entgelt ohne Schwangerschaft. -/
inductive Saison where
  | durchschnitt
  | ohneSchwangerschaft
  deriving DecidableEq, Repr

/-- @key p14/abs1/satz4 -/
def saisonEntgelt (solcheArbeitenLaufen : Bool) : Saison :=
  if solcheArbeitenLaufen then .durchschnitt else .ohneSchwangerschaft

/-- § 14 Abs 4: Anteil der sonstigen (etwa einmaligen) Bezüge, der in einem Kalenderjahr mit Wochengeld bleibt:
    Jahresanteil ohne die Bezugstage, abgerundet und aufgerundet. `none` bei unmöglichen Tagen.
    @key p14/abs4 -/
def sonderzahlungAnteil (bezugCent wochengeldTage jahrTage : Nat) : Option (Nat × Nat) :=
  if (jahrTage != 365 && jahrTage != 366) || jahrTage < wochengeldTage then none
  else
    let z := bezugCent * (jahrTage - wochengeldTage)
    some (z / jahrTage, (z + (jahrTage - 1)) / jahrTage)

theorem mschg_sonderzahlung_anteil :
    sonderzahlungAnteil 365000 0 365 = some (365000, 365000) ∧ sonderzahlungAnteil 365000 112 365 = some (253000, 253000) ∧
    sonderzahlungAnteil 100000 100 365 = some (72602, 72603) ∧ sonderzahlungAnteil 100000 365 365 = some (0, 0) ∧
    sonderzahlungAnteil 100000 366 365 = none ∧ sonderzahlungAnteil 100000 10 360 = none ∧
    saisonEntgelt true = .durchschnitt ∧ saisonEntgelt false = .ohneSchwangerschaft := by decide

/-- § 10 Abs 5: vor 2000 und bei einem Ende am Karfreitag offen; § 14 Abs 4: Schaltjahr und Rundung; § 14 Abs 3 bei der
    Freistellung mit Zeugnis. -/
theorem mschg_raender :
    wiederaufnahmeAntrag .zivilrecht ⟨1999, 9, 1⟩ ⟨1999, 12, 31⟩ ⟨2000, 1, 10⟩ true = some .offen ∧
    wiederaufnahmeAntrag .zivilrecht ⟨1999, 9, 1⟩ ⟨2000, 1, 1⟩ ⟨2000, 1, 10⟩ true = some .ja ∧
    wiederaufnahmeAntrag .zivilrecht ⟨2026, 1, 1⟩ ⟨2026, 2, 3⟩ ⟨2026, 4, 7⟩ true = some .offen ∧
    sonderzahlungAnteil 366 0 366 = some (366, 366) ∧ sonderzahlungAnteil 1 364 365 = some (0, 1) ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .freistellung3Abs3 .keineMoeglichkeit true false = some .ruhtSozialleistung := by
  decide +kernel

end AustrianLawLean.MSchG.BefristungEntgelt10
