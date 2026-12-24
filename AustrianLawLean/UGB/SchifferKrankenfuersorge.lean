import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferEntlassungHeuer

/-!
# Seehandel: Krankenfürsorge für den Schiffer, Rückbeförderung und Heuer bei Krankheit (§§ 553 bis 553c UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 553 (`NOR12022084`), § 553a (`NOR12021418`), § 553b (`NOR12021419`), § 553c (`NOR12021420`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Schiffer‘ (Inkrafttreten laut RIS: § 553 am 15. 4. 1981, BGBl. Nr. 174/1981; §§ 553a bis 553c am 1. 3. 1939, § 553c zuletzt geändert durch dRGBl. I S 218/1902 laut Dokumentkopf). **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 553 bis 553c trägt keinen Aufhebungs- und keinen Derogationsvermerk. § 553 verweist auf die Reichsversicherungsordnung (§ 184 Abs 3, nicht gelesen) und nennt als Entscheidungsstelle den ‚Bundesminister für Verkehr‘. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w, kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wann der Reeder die Kosten der Krankenfürsorge zu tragen hat und was sie umfasst (§ 553 Abs 1 und 2), die Wahl im Inland und die Überweisung (Abs 3), die Krankenanstalt, die Überführung und die Verwirkung (Abs 4 bis 6), das Ende der Fürsorge nach Verlassen des Schiffes, nach 26 Wochen, bei Betriebsunfall (Abs 7 bis 10), die vorläufige Entscheidung (Abs 11), die Rückbeförderung oder Vergütung (§ 553a), der Bezug der Heuer und die Belohnung (§ 553b) und der Ausschluss bei strafbarer Handlung oder widerrechtlichem Verlassen (§ 553c). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 553 UGB:**
  * § 553 Abs 1 Satz 1: „Wenn der Schiffer nach Antritt des Dienstes wegen einer Krankheit oder Verletzung der Heilbehandlung bedarf oder arbeitsunfähig wird, so ist der Reeder verpflichtet, die Kosten der Verpflegung und Heilbehandlung (Krankenfürsorge) zu tragen, solange der Schiffer sich an Bord des Schiffes oder auf einer durch den Dienst veranlaßten Reise befindet.“
  * § 553 Abs 1 Satz 2: „Die Verpflichtung des Reeders tritt nicht ein, wenn der Schiffer im Ausland in den Dienst getreten ist, die Krankheit oder Verletzung schon vor dem Eintritt in das Dienstverhältnis bestand und der Schiffer wegen der Krankheit oder Verletzung die Reise nicht angetreten hat.“
  * § 553 Abs 2: „Die Krankenfürsorge umfaßt die Verpflegung des Kranken und die Heilbehandlung; zur Heilbehandlung gehört die ärztliche Behandlung sowie die Versorgung mit Arznei und den gebräuchlichen Heilmitteln, die an Bord des Schiffes vorhanden sein müssen oder während des Aufenthaltes in einem Hafen zu beschaffen sind.“
  * § 553 Abs 3 Satz 1: „Liegt das Schiff in einem inländischen Hafen, so hat der Schiffer, solange er im Dienste bleibt, die Wahl zwischen der Heilbehandlung auf Kosten des Reeders und der Krankenpflege des Trägers der Krankenversicherung.“
  * § 553 Abs 3 Satz 2: „Der Reeder kann jedoch den Schiffer an den Träger der Krankenversicherung überweisen, wenn ein Schiffsarzt oder ein Vertragsarzt des Reeders nicht zur Verfügung steht oder wenn die Krankheit oder das Verhalten des Kranken das Verbleiben im Dienste nicht zulassen oder den Erfolg der Behandlung gefährden.“
  * § 553 Abs 4 Satz 1: „Der Reeder ist berechtigt, dem Schiffer im Ausland die Verpflegung und Heilbehandlung in einer Krankenanstalt zu gewähren.“
  * § 553 Abs 4 Satz 2: „Hat der Schiffer an dem Orte, wo er das Schiff verläßt oder in eine Krankenanstalt aufgenommen werden soll, einen eigenen Haushalt oder Familienangehörige, mit denen er in häuslicher Gemeinschaft lebt, so kann die Aufnahme in die Krankenanstalt ohne seine Zustimmung nur unter den Voraussetzungen des § 184, Abs. 3, der Reichsversicherungsordnung erfolgen.“
  * § 553 Abs 4 Satz 3: „In den Fällen des § 184, Abs. 3, Nr. 1, 2, 4, der Reichsversicherungsordnung soll der Reeder möglichst Krankenanstaltspflege gewähren.“
  * § 553 Abs 5: „Ein Schiffer, der wegen Krankheit oder Verletzung im Ausland zurückgeblieben ist, kann mit seiner Einwilligung und der des behandelnden Arztes in sein Heimatland überführt werden.“
  * § 553 Abs 6: „Der Schiffer, der sich ohne berechtigten Grund weigert, die angebotene Heilbehandlung oder Krankenanstaltspflege anzunehmen, verwirkt, solange er sich weigert, den Anspruch auf kostenfreie Krankenfürsorge; diese Zeitdauer wird in den für die Krankenfürsorge bestimmten Zeitraum eingerechnet.“
  * § 553 Abs 7: „Die Krankenfürsorge endet, sobald der Schiffer in einem inländischen Hafen das Schiff verläßt, sie ist jedoch, wenn mit der Unterbrechung Gefahr verbunden ist, fortzusetzen, bis der zuständige Träger der Krankenversicherung anzeigt, daß er die Leistungen der Krankenversicherung übernimmt.“
  * § 553 Abs 8 Satz 1: „Im Ausland hat der Reeder die Krankenfürsorge auch für die Zeit nach dem Verlassen des Schiffes zu gewähren, wenn der Schiffer wegen der Krankheit oder Verletzung das Schiff hat verlassen müssen.“
  * § 553 Abs 8 Satz 2: „Die Krankenfürsorge endet mit dem Ablauf der sechsundzwanzigsten Woche nach dem Verlassen des Schiffes; sie endet schon vor dem Ablauf dieser Frist, wenn der Schiffer vorher in das Inland zurückbefördert ist oder zurückkehrt.“
  * § 553 Abs 9: „Ist der Schiffer nicht gegen Krankheit nach der Reichsversicherungsordnung versichert, so endet die Krankenfürsorge, wenn er die Reise nicht angetreten hat, mit dem Ablauf der sechsundzwanzigsten Woche seit der Erkrankung oder Verletzung, andernfalls mit dem Ablauf der sechsundzwanzigsten Woche seit dem Verlassen des Schiffes.“
  * § 553 Abs 10: „Bei Verletzung infolge eines Betriebsunfalles hört dem Verletzten gegenüber die Fürsorge auf, sobald der zuständige Träger der Unfallversicherung dem Reeder anzeigt, daß er mit seinen Leistungen beginnt.“
  * § 553 Abs 11: „Bei Streit zwischen dem Schiffer und seinem Reeder über die Krankenfürsorge entscheidet vorläufig der Bundesminister für Verkehr.“
* **§ 553a UGB:**
  * § 553a: „Wenn der Schiffer nicht mit dem Schiffe nach dem Heimatshafen oder dem Hafen, wo er geheuert worden ist, zurückkehrt, gebührt ihm ferner freie Zurückbeförderung (§ 547) oder nach seiner Wahl eine entsprechende Vergütung.“
* **§ 553b UGB:**
  * § 553b Abs 1 Satz 1: „Die Heuer, einschließlich aller sonst bedungenen Vorteile, bezieht der erkrankte oder verletzte Schiffer: wenn er die Reise nicht antritt, bis zur Einstellung des Dienstes; wenn er die Reise angetreten hat, bis zu dem Tage, an welchem er das Schiff verläßt.“
  * § 553b Abs 1 Satz 2: „Der Bezug der Heuer wird während des Aufenthalts in einer Krankenanstalt nicht gekürzt.“
  * § 553b Abs 2: „Ist der Schiffer bei Verteidigung des Schiffes zu Schaden gekommen, so hat er überdies auf eine angemessene, erforderlichenfalls von dem Richter zu bestimmende Belohnung Anspruch.“
* **§ 553c UGB:**
  * § 553c: „Auf den Schiffer, welcher die Krankheit oder Verletzung durch eine strafbare Handlung sich zugezogen oder den Dienst widerrechtlich verlassen hat, finden die §§ 553 bis 553b keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 553, § 553a, § 553b und § 553c (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §553“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 553 Abs 1 Satz 1 verpflichtet den Reeder, die Kosten ‚zu tragen, solange der Schiffer sich an Bord des Schiffes oder auf einer durch den Dienst veranlaßten Reise befindet‘: Das Modell liest das als hinreichende Bedingung für die Pflicht (alle Voraussetzungen feststehend, dann Pflicht), nicht als Aussage, dass sie sonst nie besteht (Abs 8 und 9 kennen die Fürsorge nach dem Verlassen). Der Ausnahmetatbestand des Satzes 2 nennt drei Voraussetzungen, die zugleich vorliegen müssen; fehlt eine feststehend, tritt die Ausnahme nicht ein.
* § 553 Abs 2 sagt ‚die gebräuchlichen Heilmittel, die an Bord des Schiffes vorhanden sein müssen oder während des Aufenthaltes in einem Hafen zu beschaffen sind‘: Wer bestimmt, welche Heilmittel an Bord vorhanden sein müssen (die Seemannsordnung?), sagt der Text nicht; ob ein Heilmittel ‚gebräuchlich‘ ist, ist eine Wertung. Ob die Aufzählung abschließend ist, sagt ‚umfaßt‘ nicht: Das Modell sagt ‚ja‘ zu den genannten Leistungen und lässt alles Weitere offen.
* § 553 Abs 3 Satz 2 sagt ‚wenn … oder wenn … oder … den Erfolg der Behandlung gefährden‘: Das Modell liest die drei Fälle als alternative hinreichende Bedingungen für die Überweisung; ob sie auch notwendig sind, sagt ‚jedoch … kann‘ nicht. ‚Das Verhalten des Kranken‘ und ‚Verbleiben im Dienste nicht zulassen‘ sind Wertungen.
* § 553 Abs 4 Satz 2 verweist für die Aufnahme ohne Zustimmung auf § 184 Abs 3 der Reichsversicherungsordnung; diese Vorschrift ist nicht gelesen. ‚Nur unter den Voraussetzungen‘ ist eine notwendige Bedingung: Fehlen die Voraussetzungen feststehend, ist die Aufnahme ohne Zustimmung nicht zulässig (`nein`); liegen sie vor, sagt Satz 2 nicht, dass sie zulässig ist (`offen`). Der Verweis in Satz 3 auf die Nummern 1, 2 und 4 ist als Eingabe (Nummer des Falles) gemodelt; was diese Nummern regeln, ist nicht geprüft. ‚Soll möglichst‘ ist eine Sollvorschrift mit Einschränkung durch die Möglichkeit: Das Modell sagt ‚ja‘ zum Bestehen des Sollens und lässt die Möglichkeit offen.
* § 553 Abs 5 sagt ‚kann mit seiner Einwilligung und der des behandelnden Arztes überführt werden‘: Das Modell nimmt beide Einwilligungen als hinreichend für die Befugnis; ob sie auch notwendig sind, lässt es offen.
* § 553 Abs 6 sagt, wer sich ohne berechtigten Grund weigert, ‚verwirkt, solange er sich weigert‘: Wer die Heilbehandlung anbietet und was ein berechtigter Grund ist, sagt der Text nicht (Wertung). ‚Diese Zeitdauer wird in den für die Krankenfürsorge bestimmten Zeitraum eingerechnet‘: Das Ende des Zeitraums hängt nicht von den Tagen der Weigerung ab (Beweissatz).
* § 553 Abs 7 sagt ‚wenn mit der Unterbrechung Gefahr verbunden ist‘ ohne zu sagen, für wen und von wem festzustellen: Wertung. ‚Bis der zuständige Träger anzeigt, daß er die Leistungen übernimmt‘ nennt keine Form der Anzeige.
* § 553 Abs 8 Satz 2 und Abs 9 nennen die ‚sechsundzwanzigste Woche‘ ‚nach dem Verlassen‘ oder ‚seit der Erkrankung‘: Das Modell rechnet das Ende als den Tag, der 26 Wochen (182 Tage) nach dem Tag des Ereignisses liegt (Wochenfrist nach Art 5 EuFrÜb: der Tag des Ereignisses zählt nicht mit). Ob ein Ende auf einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, ordnet das UGB nicht an: Das Modell gibt ‚ja‘ (nicht abgelaufen) bis zum rechnerischen Ende einschließlich, ‚nein‘ nach dem spätesten möglichen Ende (Art 5, Karfreitag offen) und dazwischen ‚offen‘. ‚Endet schon vor dem Ablauf … wenn er vorher … zurückkehrt‘: Das Modell gibt am Tag der Rückkehr selbst ‚offen‘ (ob die Fürsorge am Rückkehrtag noch besteht, sagt der Text nicht), davor ‚ja‘, danach ‚nein‘. ‚Zurückbefördert ist oder zurückkehrt‘ unterscheidet das Modell nicht.
* § 553 Abs 10 nennt die Anzeige des Trägers der Unfallversicherung ‚sobald‘: Das Modell nimmt den Tag der Anzeige als Eingabe und gibt keine Frist.
* § 553 Abs 11 nennt den ‚Bundesminister für Verkehr‘: Ob und welche Stelle das heute ist, ist nicht geprüft; das Modell nimmt die Stelle als Eingabe (Wertung der Zuständigkeit) und sagt nichts über Verfahren und Rechtsmittel.
* § 553a sagt ‚nicht mit dem Schiffe nach dem Heimatshafen oder dem Hafen, wo er geheuert worden ist, zurückkehrt‘: Ob das die Rückkehr zu keinem der beiden Häfen meint (Lesart des Modells) oder zu einem von beiden nicht, sagt der Text nicht; bei Rückkehr zu einem der beiden Häfen sagt das Modell `offen`. ‚Entsprechende Vergütung‘ ist nicht beziffert.
* § 553b Abs 1 Satz 1 sagt ‚bis zur Einstellung des Dienstes‘ und ‚bis zu dem Tage, an welchem er das Schiff verläßt‘: ob der Grenztag mitzählt, sagt ‚bis zu‘ nicht (Grenztag `offen`). Ob nach dem Grenztag noch ein Heuerbezug aus anderem Grund besteht, sagt § 553b nicht (`offen`, nicht `nein`).
* § 553b Abs 2 sagt ‚angemessene, erforderlichenfalls von dem Richter zu bestimmende Belohnung‘: Wer ‚der Richter‘ ist und wie die Angemessenheit bestimmt wird, sagt der Text nicht; das Modell rechnet nur, dass eine vereinbarte Belohnung vorgeht und sonst die richterliche gilt.
* § 553c sagt ‚finden die §§ 553 bis 553b keine Anwendung‘: Ob damit nur § 553 bis 553b gemeint sind oder auch der Anspruch aus der Seemannsordnung, sagt der Text nicht. ‚Strafbare Handlung‘ und ‚widerrechtlich verlassen‘ sind Wertungen; ob eine Verurteilung nötig ist, sagt der Text nicht.

## Befunde

* **Pflicht des Reeders (`reeder_traegt_gdw`, `reeder_beispiele`):** Der Reeder trägt die Kosten feststehend, wenn Dienst angetreten, Heilbehandlung nötig und der Schiffer an Bord oder auf Dienstreise ist und die Ausnahme des Satzes 2 (alle drei Voraussetzungen) feststehend nicht vorliegt; bei feststehender Ausnahme gerade nicht.
* **Umfang und Wahl (`umfang_gdw`, `wahl_gdw`, `ueberweisung_gdw`):** Verpflegung, ärztliche Behandlung und gebräuchliche Heilmittel gehören dazu; die Wahl im Inland besteht, solange der Schiffer im Dienst bleibt; die Überweisung ist befugt bei jedem der drei Fälle.
* **Krankenanstalt (`zustimmung_gdw`, `soll_gdw`, `ueberfuehrung_gdw`, `verwirkung_gdw`):** Aufnahme ohne Zustimmung bei Haushalt nur unter den Voraussetzungen des § 184 Abs 3 RVO (notwendig, nicht hinreichend); Verwirkung bei Weigerung ohne berechtigten Grund, ohne Auswirkung auf das Ende (`weigerung_unerheblich`).
* **Ende der Fürsorge (`ende_inland_gdw`, `ende26_beispiele`, `rueckkehr_gdw`, `nichtversichert_gdw`, `betriebsunfall_gdw`):** Im Inland endet sie beim Verlassen, bei Gefahr erst mit Anzeige; im Ausland mit Ablauf der 26. Woche, früher bei Rückkehr; für Nichtversicherte vom Tag der Erkrankung oder des Verlassens; bei Betriebsunfall mit Anzeige des Unfallversicherungsträgers. Beispiele an Samstag, Feiertag und Karfreitag.
* **Entscheidung (`entscheidung_gdw`):** Vorläufig entscheidet der Bundesminister für Verkehr, nur bei Streit.
* **Rückbeförderung, Heuer, Belohnung, Ausschluss (`rueckbefoerderung_553a_gdw`, `heuerbezug_gdw`, `krankenanstalt_nicht_gekuerzt`, `belohnung_gdw`, `ausschluss_gdw`, `gesamt_gdw`):** Rückbeförderung oder Vergütung bei Nichtrückkehr zu beiden Häfen; Heuer bis Einstellung oder bis zum Verlassen (Grenztag `offen`); Belohnung bei Verteidigung des Schiffes; bei strafbarer Handlung oder widerrechtlichem Verlassen keine Anwendung.

**Annahmen:**
* Tage als Kalendertage, 26 Wochen als 182 Tage; das Fristende nach Art 5 EuFrÜb (`Grundlagen.Fristende`, Karfreitag offen). Tatsachen (Dienstantritt, Reise angetreten, Inland oder Ausland, Anzeige) sind Pflichteingaben; unbestimmte Rechtsbegriffe (Gefahr, berechtigter Grund, strafbare Handlung, widerrechtlich, gebräuchlich) sind Wertungen mit Voreinstellung ‚offen‘.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf (formell geltend, selten angewendet).

## Nicht modelliert

* § 184 Abs 3 der Reichsversicherungsordnung und die Krankenversicherung nach dieser Ordnung (nicht gelesen), die Leistungen des Trägers der Krankenversicherung und der Unfallversicherung, die Seemannsordnung (Vorrat an Heilmitteln an Bord), das Verfahren und die Rechtsmittel gegen die vorläufige Entscheidung des Bundesministers für Verkehr, die Höhe der Vergütung nach § 553a und der Belohnung nach § 553b Abs 2 sowie die Anspruchskonkurrenz zum Entlassungsrecht der §§ 545 bis 552 (siehe das Modul zur Entlassung und Heuer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 553 bis 553c UGB (Seehandel: Krankenfürsorge des Schiffers, Kostenpflicht des Reeders und Ausnahme, Umfang, Wahl und Überweisung, Krankenanstalt, Überführung, Verwirkung, Ende nach Verlassen und nach 26 Wochen, Betriebsunfall, vorläufige Entscheidung, Rückbeförderung, Heuerbezug, Belohnung, Ausschluss) | `reeder_traegt_gdw`, `umfang_gdw`, `wahl_gdw`, `ueberweisung_gdw`, `zustimmung_gdw`, `soll_gdw`, `ueberfuehrung_gdw`, `verwirkung_gdw`, `weigerung_unerheblich`, `ende_inland_gdw`, `ende26_beispiele`, `rueckkehr_gdw`, `nichtversichert_gdw`, `betriebsunfall_gdw`, `entscheidung_gdw`, `rueckbefoerderung_553a_gdw`, `heuerbezug_gdw`, `krankenanstalt_nicht_gekuerzt`, `belohnung_gdw`, `ausschluss_gdw`, `gesamt_gdw`

namespace AustrianLawLean.UGB.SchifferKrankenfuersorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferEntlassungHeuer (anspruchBisAblauf Wahl)

/-! ## § 553 Abs 1: Kostenpflicht des Reeders -/

/-- § 553 Abs 1 Satz 2 (Ausnahme): Die Verpflichtung des Reeders tritt nicht ein, wenn der Schiffer im Ausland in den Dienst getreten ist, die Krankheit oder Verletzung schon vor dem Eintritt in das Dienstverhältnis bestand und der Schiffer wegen der Krankheit oder Verletzung die Reise nicht angetreten hat: Die Ausnahme liegt vor (`ja`), wenn alle drei Voraussetzungen feststehen; sie liegt nicht vor (`nein`), wenn eine feststehend fehlt; sonst `offen`.
    @key p553/abs1/satz2 -/
def ausnahmeKostenpflicht (imAuslandInDienstGetreten krankheitBestandVorDienstverhaeltnis reiseWegenDerKrankheitNichtAngetreten : Wertung) : Wertung :=
  Wertung.und (Wertung.und imAuslandInDienstGetreten krankheitBestandVorDienstverhaeltnis) reiseWegenDerKrankheitNichtAngetreten

/-- § 553 Abs 1 Satz 1 und 2: Hat der Schiffer den Dienst angetreten, bedarf er wegen Krankheit oder Verletzung der Heilbehandlung oder wird arbeitsunfähig und befindet er sich an Bord oder auf einer durch den Dienst veranlassten Reise, so ist der Reeder zur Kostentragung verpflichtet (`ja`), außer die Ausnahme des Satzes 2 liegt vor (`nein`: die Verpflichtung tritt nicht ein); sonst `offen`.
    @key p553/abs1/satz1 -/
def reederTraegtKosten (dienstAngetreten heilbehandlungOderArbeitsunfaehig anBordOderAufDienstreise ausnahme : Wertung) : Wertung :=
  match ausnahme with
  | .ja => .nein
  | .nein => nurJa (Wertung.und (Wertung.und dienstAngetreten heilbehandlungOderArbeitsunfaehig) anBordOderAufDienstreise)
  | .offen => .offen

/-- **Befund (§ 553 Abs 1):** Der Reeder trägt die Kosten feststehend genau dann, wenn die drei Voraussetzungen feststehen und die Ausnahme feststehend nicht vorliegt; die Verpflichtung tritt feststehend nicht ein genau bei feststehender Ausnahme. -/
theorem reeder_traegt_gdw (d h a x : Wertung) :
    (reederTraegtKosten d h a x = .ja ↔ d = .ja ∧ h = .ja ∧ a = .ja ∧ x = .nein) ∧ (reederTraegtKosten d h a x = .nein ↔ x = .ja) := by
  cases d <;> cases h <;> cases a <;> cases x <;> simp [reederTraegtKosten, nurJa, Wertung.und]

/-- Die Ausnahme liegt genau bei allen drei feststehenden Voraussetzungen vor, nicht bei einer fehlenden. -/
theorem ausnahme_gdw (a b c : Wertung) :
    (ausnahmeKostenpflicht a b c = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja) ∧ (ausnahmeKostenpflicht a b c = .nein ↔ a = .nein ∨ b = .nein ∨ c = .nein) := by
  cases a <;> cases b <;> cases c <;> simp [ausnahmeKostenpflicht, Wertung.und]

theorem reeder_beispiele :
    reederTraegtKosten .ja .ja .ja (ausnahmeKostenpflicht .nein .ja .ja) = .ja ∧
    reederTraegtKosten .ja .ja .ja (ausnahmeKostenpflicht .ja .ja .ja) = .nein ∧
    reederTraegtKosten .ja .ja .ja (ausnahmeKostenpflicht .ja .offen .ja) = .offen ∧
    reederTraegtKosten .ja .ja .offen (ausnahmeKostenpflicht .nein .ja .ja) = .offen ∧
    reederTraegtKosten .nein .ja .ja (ausnahmeKostenpflicht .nein .ja .ja) = .offen ∧
    reederTraegtKosten .ja .ja .ja (ausnahmeKostenpflicht .ja .ja .nein) = .ja := by decide

/-! ## § 553 Abs 2: Umfang -/

/-- Eine Leistung der Krankenfürsorge. -/
inductive Leistung where
  | verpflegung
  | aerztlicheBehandlung
  /-- Arznei oder Heilmittel; `gebraeuchlich` sagt, ob es ein gebräuchliches Heilmittel ist. -/
  | arzneiOderHeilmittel (gebraeuchlich : Wertung)
  /-- Jede andere Leistung: Abs 2 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 553 Abs 2: Die Krankenfürsorge umfasst die Verpflegung des Kranken und die Heilbehandlung, dazu die ärztliche Behandlung sowie die Versorgung mit Arznei und den gebräuchlichen Heilmitteln, die an Bord vorhanden sein müssen oder im Hafen zu beschaffen sind (`ja`, bei Arznei oder Heilmitteln nur, wenn das Heilmittel feststehend gebräuchlich ist); jede andere Leistung: `offen`.
    @key p553/abs2 -/
def fuersorgeUmfasst : Leistung → Wertung
  | .verpflegung => .ja
  | .aerztlicheBehandlung => .ja
  | .arzneiOderHeilmittel g => nurJa g
  | .andere => .offen

/-- **Befund (§ 553 Abs 2):** Umfasst feststehend genau Verpflegung, ärztliche Behandlung und gebräuchliche Arznei oder Heilmittel; nie ‚nein‘. -/
theorem umfang_gdw (l : Leistung) :
    (fuersorgeUmfasst l = .ja ↔ l = .verpflegung ∨ l = .aerztlicheBehandlung ∨ l = .arzneiOderHeilmittel .ja) ∧ fuersorgeUmfasst l ≠ .nein := by
  cases l with
  | verpflegung => simp [fuersorgeUmfasst]
  | aerztlicheBehandlung => simp [fuersorgeUmfasst]
  | andere => simp [fuersorgeUmfasst]
  | arzneiOderHeilmittel g => cases g <;> simp [fuersorgeUmfasst, nurJa]

/-! ## § 553 Abs 3: Wahl und Überweisung im Inland -/

/-- § 553 Abs 3 Satz 1: Liegt das Schiff in einem inländischen Hafen, so hat der Schiffer, solange er im Dienste bleibt, die Wahl zwischen der Heilbehandlung auf Kosten des Reeders und der Krankenpflege des Trägers der Krankenversicherung (`ja`); sonst sagt Satz 1 nichts (`offen`).
    @key p553/abs3/satz1 -/
def schifferHatWahl (schiffInInlaendischemHafen bleibtImDienst : Bool) : Wertung := if schiffInInlaendischemHafen && bleibtImDienst then .ja else .offen

/-- **Befund (§ 553 Abs 3 Satz 1):** Die Wahl besteht feststehend genau bei Inlandshafen und Verbleiben im Dienst; sonst offen, nie ‚nein‘. -/
theorem wahl_gdw (h d : Bool) : (schifferHatWahl h d = .ja ↔ h = true ∧ d = true) ∧ schifferHatWahl h d ≠ .nein := by
  cases h <;> cases d <;> simp [schifferHatWahl]

/-- § 553 Abs 3 Satz 2: Der Reeder kann den Schiffer an den Träger der Krankenversicherung überweisen, wenn ein Schiffsarzt oder Vertragsarzt des Reeders nicht zur Verfügung steht oder wenn die Krankheit oder das Verhalten des Kranken das Verbleiben im Dienste nicht zulassen oder den Erfolg der Behandlung gefährden: Bei einem der drei Fälle (`ja`: befugt); sonst `offen`.
    @key p553/abs3/satz2 -/
def ueberweisungBefugt (arztNichtVerfuegbar verbleibenUnzulaessig erfolgGefaehrdet : Wertung) : Wertung :=
  nurJa (Wertung.oder (Wertung.oder arztNichtVerfuegbar verbleibenUnzulaessig) erfolgGefaehrdet)

/-- **Befund (§ 553 Abs 3 Satz 2):** Befugt feststehend genau dann, wenn einer der drei Fälle feststeht; sonst offen, nie ‚nein‘. -/
theorem ueberweisung_gdw (a v e : Wertung) :
    (ueberweisungBefugt a v e = .ja ↔ a = .ja ∨ v = .ja ∨ e = .ja) ∧ ueberweisungBefugt a v e ≠ .nein := by
  cases a <;> cases v <;> cases e <;> simp [ueberweisungBefugt, nurJa, Wertung.oder]

/-! ## § 553 Abs 4: Krankenanstalt im Ausland -/

/-- § 553 Abs 4 Satz 1: Der Reeder ist berechtigt, dem Schiffer im Ausland die Verpflegung und Heilbehandlung in einer Krankenanstalt zu gewähren (`ja`); im Inland sagt Satz 1 nichts (`offen`).
    @key p553/abs4/satz1 -/
def krankenanstaltBerechtigt (imAusland : Bool) : Wertung := if imAusland then .ja else .offen

/-- § 553 Abs 4 Satz 2: Hat der Schiffer am Ort einen eigenen Haushalt oder Familienangehörige in häuslicher Gemeinschaft, so kann die Aufnahme in die Krankenanstalt ohne seine Zustimmung nur unter den Voraussetzungen des § 184 Abs 3 der Reichsversicherungsordnung (nicht gelesen, Eingabe) erfolgen: Fehlen sie feststehend, ist die Aufnahme ohne Zustimmung nicht zulässig (`nein`); liegen sie vor, sagt Satz 2 nicht, dass sie zulässig ist (`offen`); ohne Haushalt oder mit Zustimmung sagt Satz 2 nichts (`offen`).
    @key p553/abs4/satz2 -/
def aufnahmeOhneZustimmungZulaessig (hatHaushaltOderFamilie zugestimmt : Bool) (voraussetzungenNach184Abs3Rvo : Wertung) : Wertung :=
  if hatHaushaltOderFamilie && !zugestimmt then
    (match voraussetzungenNach184Abs3Rvo with
      | .nein => .nein
      | _ => .offen)
  else .offen

/-- **Befund (§ 553 Abs 4 Satz 2):** Nicht zulässig feststehend genau bei Haushalt oder Familie, fehlender Zustimmung und feststehend fehlenden Voraussetzungen; nie ‚ja‘ (notwendige, nicht hinreichende Bedingung). -/
theorem zustimmung_gdw (h z : Bool) (v : Wertung) :
    (aufnahmeOhneZustimmungZulaessig h z v = .nein ↔ h = true ∧ z = false ∧ v = .nein) ∧ aufnahmeOhneZustimmungZulaessig h z v ≠ .ja := by
  cases h <;> cases z <;> cases v <;> simp [aufnahmeOhneZustimmungZulaessig]

/-- Nummer des Falles in § 184 Abs 3 der Reichsversicherungsordnung (Inhalt nicht gelesen, Eingabe). -/
inductive Nr184 where
  | nr1
  | nr2
  | nr3
  | nr4
  /-- Jede andere Nummer oder Fall außerhalb. -/
  | andere
  deriving DecidableEq, Repr

/-- § 553 Abs 4 Satz 3: In den Fällen des § 184 Abs 3 Nr 1, 2, 4 der Reichsversicherungsordnung soll der Reeder möglichst Krankenanstaltspflege gewähren: Das Sollen besteht (`ja`); ob die Gewährung möglich ist, sagt der Text nicht (hier nicht modelliert); in anderen Fällen sagt Satz 3 nichts (`offen`).
    @key p553/abs4/satz3 -/
def sollKrankenanstaltspflege : Nr184 → Wertung
  | .nr1 | .nr2 | .nr4 => .ja
  | .nr3 | .andere => .offen

/-- **Befund (§ 553 Abs 4 Satz 3):** Das Sollen besteht feststehend genau bei den Nummern 1, 2 und 4; sonst offen, nie ‚nein‘. -/
theorem soll_gdw (n : Nr184) :
    (sollKrankenanstaltspflege n = .ja ↔ n = .nr1 ∨ n = .nr2 ∨ n = .nr4) ∧ sollKrankenanstaltspflege n ≠ .nein := by
  cases n <;> simp [sollKrankenanstaltspflege]

/-! ## § 553 Abs 5 und 6: Überführung und Verwirkung -/

/-- § 553 Abs 5: Ein Schiffer, der wegen Krankheit oder Verletzung im Ausland zurückgeblieben ist, kann mit seiner Einwilligung und der des behandelnden Arztes in sein Heimatland überführt werden (`ja`: befugt, wenn beide feststehen); sonst `offen`.
    @key p553/abs5 -/
def ueberfuehrungBefugt (imAuslandZurueckgeblieben : Bool) (einwilligungSchiffer einwilligungArzt : Wertung) : Wertung :=
  if imAuslandZurueckgeblieben then nurJa (Wertung.und einwilligungSchiffer einwilligungArzt) else .offen

/-- **Befund (§ 553 Abs 5):** Befugt feststehend genau bei Zurückbleiben im Ausland und beiden Einwilligungen; sonst offen, nie ‚nein‘. -/
theorem ueberfuehrung_gdw (z : Bool) (s a : Wertung) :
    (ueberfuehrungBefugt z s a = .ja ↔ z = true ∧ s = .ja ∧ a = .ja) ∧ ueberfuehrungBefugt z s a ≠ .nein := by
  cases z <;> cases s <;> cases a <;> simp [ueberfuehrungBefugt, nurJa, Wertung.und]

/-- § 553 Abs 6 Satz 1: Der Schiffer, der sich ohne berechtigten Grund weigert, die angebotene Heilbehandlung oder Krankenanstaltspflege anzunehmen, verwirkt, solange er sich weigert, den Anspruch auf kostenfreie Krankenfürsorge: Bei Weigerung ohne berechtigten Grund (`ja`: verwirkt); sonst `offen`.
    @key p553/abs6 -/
def anspruchVerwirkt (weigertSichAngebotAnzunehmen : Bool) (berechtigterGrund : Wertung) : Wertung :=
  if weigertSichAngebotAnzunehmen then nurJa (Wertung.nicht berechtigterGrund) else .offen

/-- **Befund (§ 553 Abs 6):** Verwirkt feststehend genau bei Weigerung ohne feststehend berechtigten Grund; sonst offen, nie ‚nein‘ (der Text sagt nicht, dass bei berechtigter Weigerung nichts verwirkt wird). -/
theorem verwirkung_gdw (w : Bool) (g : Wertung) :
    (anspruchVerwirkt w g = .ja ↔ w = true ∧ g = .nein) ∧ anspruchVerwirkt w g ≠ .nein := by
  cases w <;> cases g <;> simp [anspruchVerwirkt, nurJa, Wertung.nicht]

/-- Das Ende des für die Krankenfürsorge bestimmten Zeitraums (26 Wochen, hier 182 Tage nach dem Ereignistag) hängt nicht von der Dauer einer Weigerung ab: ‚Diese Zeitdauer wird in den … Zeitraum eingerechnet‘. -/
def endeNach26Wochen (ereignistag : Datum) (_tageDerWeigerung : Nat) : Datum := Datum.plusTage ereignistag 182

/-- **Befund (§ 553 Abs 6 Halbsatz 2):** Die Weigerung verschiebt das Ende nicht. -/
theorem weigerung_unerheblich (e : Datum) (a b : Nat) : endeNach26Wochen e a = endeNach26Wochen e b := rfl

/-! ## § 553 Abs 7 bis 10: Ende der Krankenfürsorge -/

/-- § 553 Abs 7: Die Krankenfürsorge endet, sobald der Schiffer in einem inländischen Hafen das Schiff verlässt; ist mit der Unterbrechung Gefahr verbunden, ist sie fortzusetzen, bis der zuständige Träger der Krankenversicherung anzeigt, dass er die Leistungen übernimmt: Ohne Gefahr (`nein`) endet sie beim Verlassen (`ja`); bei Gefahr endet sie erst mit der Anzeige (`ja`), vorher nicht (`nein`); bei offener Gefahr ohne Anzeige `offen`; verlässt er das Schiff nicht im Inland, sagt Abs 7 nichts (`offen`).
    @key p553/abs7 -/
def endetImInland (verlaesstSchiffImInlandshafen : Bool) (gefahrMitUnterbrechung : Wertung) (traegerHatUebernahmeAngezeigt : Bool) : Wertung :=
  if verlaesstSchiffImInlandshafen then
    (match gefahrMitUnterbrechung with
      | .nein => .ja
      | .ja => if traegerHatUebernahmeAngezeigt then .ja else .nein
      | .offen => if traegerHatUebernahmeAngezeigt then .ja else .offen)
  else .offen

/-- **Befund (§ 553 Abs 7):** Das Ende steht fest genau beim Verlassen im Inlandshafen ohne Gefahr oder mit Anzeige; es steht fest nicht bei Gefahr ohne Anzeige. -/
theorem ende_inland_gdw (v : Bool) (g : Wertung) (a : Bool) :
    (endetImInland v g a = .ja ↔ v = true ∧ (g = .nein ∨ a = true)) ∧ (endetImInland v g a = .nein ↔ v = true ∧ g = .ja ∧ a = false) := by
  cases v <;> cases g <;> cases a <;> simp [endetImInland]

/-- § 553 Abs 8 Satz 1: Im Ausland hat der Reeder die Krankenfürsorge auch für die Zeit nach dem Verlassen des Schiffes zu gewähren, wenn der Schiffer wegen der Krankheit oder Verletzung das Schiff hat verlassen müssen (`ja`); sonst `offen`.
    @key p553/abs8/satz1 -/
def fuersorgeNachVerlassenImAusland (imAusland : Bool) (musstWegenKrankheitVerlassen : Wertung) : Wertung :=
  if imAusland then nurJa musstWegenKrankheitVerlassen else .offen

/-- **Befund (§ 553 Abs 8 Satz 1):** Gewährung nach dem Verlassen feststehend genau im Ausland bei feststehendem Verlassen wegen der Krankheit; sonst offen, nie ‚nein‘. -/
theorem nach_verlassen_gdw (a : Bool) (m : Wertung) :
    (fuersorgeNachVerlassenImAusland a m = .ja ↔ a = true ∧ m = .ja) ∧ fuersorgeNachVerlassenImAusland a m ≠ .nein := by
  cases a <;> cases m <;> simp [fuersorgeNachVerlassenImAusland, nurJa]

/-- Ob die Krankenfürsorge durch Ablauf von 26 Wochen seit dem Ereignistag noch nicht beendet ist: `ja` bis zum rechnerischen Ende (182 Tage nach dem Ereignistag) einschließlich, `nein` nach dem spätesten möglichen Ende (Rahmen der Verschiebung `r`, Voreinstellung Art 5 EuFrÜb, Karfreitag offen), dazwischen `offen`. Der Rahmen ist ein Parameter (AGENTS 3d): Entscheidet ein anderer Träger, kann eine andere Regel gelten. -/
def nichtDurchZeitablaufBeendet (ereignistag tag : Datum) (r : Regel := Regel.zivilrecht) : Wertung := anspruchBisAblauf (endeNach26Wochen ereignistag 0) tag r

/-- § 553 Abs 8 Satz 2: Die Krankenfürsorge endet mit dem Ablauf der 26. Woche nach dem Verlassen des Schiffes; sie endet schon vorher, wenn der Schiffer vorher in das Inland zurückbefördert ist oder zurückkehrt: Am Tag der Rückkehr gibt das Modell `offen`, davor `ja` (nicht beendet), danach `nein`.
    @key p553/abs8/satz2 -/
def nichtDurchRueckkehrBeendet (tag : Datum) (rueckkehr : Option Datum) : Wertung :=
  match rueckkehr with
  | none => .ja
  | some r => if tag.toTag < r.toTag then .ja else if tag.toTag = r.toTag then .offen else .nein

/-- § 553 Abs 8 Satz 2 (nur die beiden Endgründe): Keiner der beiden Endgründe ist eingetreten (`ja`), solange weder die 26 Wochen abgelaufen sind noch der Schiffer zurückgekehrt ist; ist einer davon eingetreten, ist die Fürsorge beendet (`nein`); sonst `offen`. Das Ergebnis `ja` heißt **nicht**, dass die Fürsorge besteht: Die Voraussetzungen des Satzes 1 (Ausland, Verlassen wegen der Krankheit), die Ausnahme des Abs 1 Satz 2 und der Ausschluss des § 553c gehen hier nicht ein (zusammen: `fuersorgeNachVerlassenBesteht`).
    @key p553/abs8/satz2 -/
def nichtDurchEndgrundBeendet (verlassen tag : Datum) (rueckkehr : Option Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.und (nichtDurchZeitablaufBeendet verlassen tag r) (nichtDurchRueckkehrBeendet tag rueckkehr)

/-- **Befund (§ 553 Abs 8 Satz 2):** Ohne Rückkehr entscheidet nur der Zeitablauf; mit Rückkehr nach dem Tag der Rückkehr ist sie beendet. -/
theorem rueckkehr_gdw (v t : Datum) (r : Datum) (g : Regel) :
    nichtDurchEndgrundBeendet v t none g = nichtDurchZeitablaufBeendet v t g ∧
    (r.toTag < t.toTag → nichtDurchEndgrundBeendet v t (some r) g = .nein) ∧
    (t.toTag < r.toTag → nichtDurchEndgrundBeendet v t (some r) g = nichtDurchZeitablaufBeendet v t g) := by
  unfold nichtDurchEndgrundBeendet
  generalize nichtDurchZeitablaufBeendet v t g = z
  refine ⟨?_, ?_, ?_⟩
  · cases z <;> simp [nichtDurchRueckkehrBeendet, Wertung.und]
  · intro h
    have h1 : ¬ t.toTag < r.toTag := by omega
    have h2 : ¬ t.toTag = r.toTag := by omega
    cases z <;> simp [nichtDurchRueckkehrBeendet, h1, h2, Wertung.und]
  · intro h
    cases z <;> simp [nichtDurchRueckkehrBeendet, h, Wertung.und]

/-- Beispiele zu § 553 Abs 8 Satz 2 (26 Wochen = 182 Tage): Verlassen am Samstag, 2. 1. 2027: rechnerisches Ende Samstag, 3. 7. 2027, nach Art 5 EuFrÜb Montag, 5. 7.: bis 3. 7. `ja`, am 4. und 5. 7. `offen`, ab 6. 7. `nein`. Verlassen am Freitag, 26. 6. 2026: Ende Freitag, 25. 12. 2026 (Weihnachten), nach Art 5 bis Montag, 28. 12. (der 26. 12. ist ebenfalls Feiertag und ein Samstag). Verlassen am Freitag, 25. 9. 2026: Ende Karfreitag, 26. 3. 2027 (Karfreitag offen): bis 26. 3. `ja`, dann `offen` bis Dienstag, 30. 3. (Samstag, Sonntag und Ostermontag, 29. 3., werden übersprungen), ab 31. 3. `nein`. Rückkehr am Dienstag, 1. 6. 2027 beendet die Fürsorge vorher. -/
theorem ende26_beispiele :
    nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 3⟩ = .ja ∧ nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 4⟩ = .offen ∧
    nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 5⟩ = .offen ∧ nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 6⟩ = .nein ∧
    nichtDurchZeitablaufBeendet ⟨2026, 6, 26⟩ ⟨2026, 12, 25⟩ = .ja ∧ nichtDurchZeitablaufBeendet ⟨2026, 6, 26⟩ ⟨2026, 12, 26⟩ = .offen ∧
    nichtDurchZeitablaufBeendet ⟨2026, 6, 26⟩ ⟨2026, 12, 28⟩ = .offen ∧ nichtDurchZeitablaufBeendet ⟨2026, 6, 26⟩ ⟨2026, 12, 29⟩ = .nein ∧
    nichtDurchZeitablaufBeendet ⟨2026, 9, 25⟩ ⟨2027, 3, 26⟩ = .ja ∧ nichtDurchZeitablaufBeendet ⟨2026, 9, 25⟩ ⟨2027, 3, 27⟩ = .offen ∧
    nichtDurchZeitablaufBeendet ⟨2026, 9, 25⟩ ⟨2027, 3, 30⟩ = .offen ∧ nichtDurchZeitablaufBeendet ⟨2026, 9, 25⟩ ⟨2027, 3, 31⟩ = .nein ∧
    nichtDurchEndgrundBeendet ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ (some ⟨2027, 6, 1⟩) = .ja ∧
    nichtDurchEndgrundBeendet ⟨2027, 1, 2⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩) = .offen ∧
    nichtDurchEndgrundBeendet ⟨2027, 1, 2⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 6, 1⟩) = .nein ∧
    nichtDurchEndgrundBeendet ⟨2027, 1, 2⟩ ⟨2027, 6, 2⟩ none = .ja := by decide +kernel

/-- **Befund (§ 553 Abs 8 Satz 2, Rahmen der Verschiebung):** Der Rahmen ist ein Parameter, nicht fest verdrahtet: Das rechnerische Ende der 26 Wochen bei Verlassen am Samstag, 2. 1. 2027, ist Samstag, 3. 7. 2027. Nach Art 5 EuFrÜb (Voreinstellung) rückt es auf Montag, 5. 7.: am Sonntag, 4. 7., ist die Zeit `offen`. Nach § 903 ABGB rückt ein Samstag nicht (nur Sonn- und Feiertage): am 4. 7. ist die Zeit abgelaufen (`nein`); am Montag, 5. 7., ebenfalls. -/
theorem ende26_rahmen_beispiele :
    nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 4⟩ = .offen ∧ nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 4⟩ Regel.abgb903 = .nein ∧
    nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 3⟩ Regel.abgb903 = .ja ∧ nichtDurchZeitablaufBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 5⟩ Regel.abgb903 = .nein ∧
    nichtDurchEndgrundBeendet ⟨2027, 1, 2⟩ ⟨2027, 7, 4⟩ none Regel.abgb903 = .nein := by decide +kernel

/-- § 553 Abs 9: Ist der Schiffer nicht gegen Krankheit nach der Reichsversicherungsordnung versichert, so endet die Krankenfürsorge, wenn er die Reise nicht angetreten hat, mit dem Ablauf der 26. Woche seit der Erkrankung oder Verletzung, andernfalls mit dem Ablauf der 26. Woche seit dem Verlassen des Schiffes: Der Ereignistag ist die Erkrankung (Reise nicht angetreten) oder das Verlassen (Reise angetreten).
    @key p553/abs9 -/
def ereignistagNichtVersicherte (reiseAngetreten : Bool) (erkrankung verlassen : Datum) : Datum := if reiseAngetreten then verlassen else erkrankung

/-- § 553 Abs 9 (Ergebnis): Bei feststehend fehlender Versicherung ist die Fürsorge nicht durch Zeitablauf beendet (`ja`), nach dem Ende beendet (`nein`) und dazwischen `offen`; ist die Versicherung nicht feststehend ‚nein‘, sagt Abs 9 nichts (`offen`).
    @key p553/abs9 -/
def nichtVersicherteNochNichtBeendet (nichtVersichert : Wertung) (reiseAngetreten : Bool) (erkrankung verlassen tag : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  match nichtVersichert with
  | .ja => nichtDurchZeitablaufBeendet (ereignistagNichtVersicherte reiseAngetreten erkrankung verlassen) tag r
  | _ => .offen

/-- **Befund (§ 553 Abs 9):** Bei Nichtversicherten zählt der Tag der Erkrankung, wenn die Reise nicht angetreten ist, sonst der Tag des Verlassens; ohne feststehende Nichtversicherung nichts. -/
theorem nichtversichert_gdw (r : Bool) (e v t : Datum) (w : Wertung) (g : Regel) :
    (r = false → nichtVersicherteNochNichtBeendet .ja r e v t g = nichtDurchZeitablaufBeendet e t g) ∧
    (r = true → nichtVersicherteNochNichtBeendet .ja r e v t g = nichtDurchZeitablaufBeendet v t g) ∧
    (w ≠ .ja → nichtVersicherteNochNichtBeendet w r e v t g = .offen) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h; subst h; rfl
  · intro h; subst h; rfl
  · intro h; cases w <;> simp_all [nichtVersicherteNochNichtBeendet]

/-- § 553 Abs 10: Bei Verletzung infolge eines Betriebsunfalles hört dem Verletzten gegenüber die Fürsorge auf, sobald der zuständige Träger der Unfallversicherung dem Reeder anzeigt, dass er mit seinen Leistungen beginnt (`ja`: aufgehört); ohne Betriebsunfall oder ohne Anzeige sagt Abs 10 nichts (`offen`).
    @key p553/abs10 -/
def endetBeiBetriebsunfall (verletztDurchBetriebsunfall unfallversicherungstraegerHatLeistungsbeginnAngezeigt : Bool) : Wertung :=
  if verletztDurchBetriebsunfall && unfallversicherungstraegerHatLeistungsbeginnAngezeigt then .ja else .offen

/-- **Befund (§ 553 Abs 10):** Aufgehört feststehend genau bei Betriebsunfall und Anzeige; sonst offen, nie ‚nein‘. -/
theorem betriebsunfall_gdw (b a : Bool) : (endetBeiBetriebsunfall b a = .ja ↔ b = true ∧ a = true) ∧ endetBeiBetriebsunfall b a ≠ .nein := by
  cases b <;> cases a <;> simp [endetBeiBetriebsunfall]

/-! ## § 553 Abs 11: vorläufige Entscheidung -/

/-- Die entscheidende Stelle. -/
inductive Stelle where
  | bundesministerFuerVerkehr
  /-- Jede andere Stelle: Abs 11 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 553 Abs 11: Bei Streit zwischen dem Schiffer und seinem Reeder über die Krankenfürsorge entscheidet vorläufig der Bundesminister für Verkehr (`ja` für diese Stelle bei Streit); für jede andere Stelle oder ohne Streit sagt Abs 11 nichts (`offen`; ob der Bundesminister für Verkehr heute zuständig ist, ist nicht geprüft).
    @key p553/abs11 -/
def entscheidetVorlaeufig (streitUeberKrankenfuersorge : Bool) (s : Stelle) : Wertung :=
  if streitUeberKrankenfuersorge then
    (match s with
      | .bundesministerFuerVerkehr => .ja
      | .andere => .offen)
  else .offen

/-- **Befund (§ 553 Abs 11):** Feststehend genau der Bundesminister für Verkehr bei Streit; sonst offen, nie ‚nein‘. -/
theorem entscheidung_gdw (b : Bool) (s : Stelle) :
    (entscheidetVorlaeufig b s = .ja ↔ b = true ∧ s = .bundesministerFuerVerkehr) ∧ entscheidetVorlaeufig b s ≠ .nein := by
  cases b <;> cases s <;> simp [entscheidetVorlaeufig]

/-! ## § 553a: Rückbeförderung oder Vergütung -/

/-- § 553a: Kehrt der Schiffer nicht mit dem Schiffe nach dem Heimatshafen oder dem Hafen, wo er geheuert worden ist, zurück, so gebührt ihm ferner freie Zurückbeförderung (§ 547) oder nach seiner Wahl eine entsprechende Vergütung: Das Modell liest ‚nicht … nach dem Heimatshafen oder dem Hafen‘ als Rückkehr zu keinem der beiden Häfen (beide `nein`); dann ein Anspruch nach Wahl (`ja`), beides zugleich nicht (`nein`); bei Rückkehr zu einem der beiden Häfen oder offener Rückkehr sagt der Text nichts (`offen`).
    @key p553a/t1 -/
def anspruchNach553a (kehrtZumHeimatshafenZurueck kehrtZumHeuerhafenZurueck : Wertung) (w : Wahl) : Wertung :=
  if kehrtZumHeimatshafenZurueck = .nein ∧ kehrtZumHeuerhafenZurueck = .nein then
    (match w with
      | .beides => .nein
      | _ => .ja)
  else .offen

/-- **Befund (§ 553a):** Ein Anspruch (Rückbeförderung oder Vergütung) feststehend genau bei Rückkehr zu keinem der beiden Häfen und höchstens einer Wahl; beides zugleich feststehend nicht. -/
theorem rueckbefoerderung_553a_gdw (a b : Wertung) (w : Wahl) :
    (anspruchNach553a a b w = .ja ↔ a = .nein ∧ b = .nein ∧ w ≠ .beides) ∧ (anspruchNach553a a b w = .nein ↔ a = .nein ∧ b = .nein ∧ w = .beides) := by
  cases a <;> cases b <;> cases w <;> simp [anspruchNach553a]

/-! ## § 553b: Heuer und Belohnung -/

/-- § 553b Abs 1 Satz 1 (Ende des Heuerbezugs): Der erkrankte oder verletzte Schiffer bezieht die Heuer, wenn er die Reise nicht antritt, bis zur Einstellung des Dienstes, wenn er sie angetreten hat, bis zu dem Tag, an dem er das Schiff verlässt.
    @key p553b/abs1/satz1 -/
def heuerBezugBis (reiseAngetreten : Bool) (einstellungDesDienstes verlaesstSchiff : Datum) : Datum := if reiseAngetreten then verlaesstSchiff else einstellungDesDienstes

/-- § 553b Abs 1 Satz 1 (nur die Zeit): Ein Tag liegt vor dem Grenztag (`ja`), am Grenztag `offen` (ob ‚bis zu‘ den Tag einschließt, sagt der Text nicht), nach dem Grenztag `offen` (§ 553b gibt dann nichts, ordnet aber auch nichts ‚nein‘ an). Das Ergebnis `ja` heißt **nicht**, dass die Heuer bezogen wird: Der Schiffer muss erkrankt oder verletzt sein, und § 553c schließt § 553b aus (zusammen: `beziehtHeuer`).
    @key p553b/abs1/satz1 -/
def liegtVorHeuerGrenztag (reiseAngetreten : Bool) (einstellungDesDienstes verlaesstSchiff tag : Datum) : Wertung :=
  if tag.toTag < (heuerBezugBis reiseAngetreten einstellungDesDienstes verlaesstSchiff).toTag then .ja else .offen

/-- **Befund (§ 553b Abs 1 Satz 1):** Vor dem Grenztag liegt der Tag feststehend; ab dem Grenztag nicht feststehend; die Wahl des Grenztags hängt von der Reise ab. -/
theorem heuerbezug_gdw (r : Bool) (e v t : Datum) :
    (liegtVorHeuerGrenztag r e v t = .ja ↔ t.toTag < (heuerBezugBis r e v).toTag) ∧ liegtVorHeuerGrenztag r e v t ≠ .nein ∧
    heuerBezugBis true e v = v ∧ heuerBezugBis false e v = e := by
  refine ⟨?_, ?_, rfl, rfl⟩
  · unfold liegtVorHeuerGrenztag; split <;> simp_all
  · unfold liegtVorHeuerGrenztag; split <;> simp

/-- § 553b Abs 1 Satz 2: Der Bezug der Heuer wird während des Aufenthalts in einer Krankenanstalt nicht gekürzt (`nein`: nicht gekürzt); sonst sagt Satz 2 nichts (`offen`).
    @key p553b/abs1/satz2 -/
def heuerGekuerzt (inKrankenanstalt : Bool) : Wertung := if inKrankenanstalt then .nein else .offen

/-- **Befund (§ 553b Abs 1 Satz 2):** In der Krankenanstalt feststehend nicht gekürzt; sonst offen, nie ‚ja‘. -/
theorem krankenanstalt_nicht_gekuerzt (k : Bool) : (heuerGekuerzt k = .nein ↔ k = true) ∧ heuerGekuerzt k ≠ .ja := by
  cases k <;> simp [heuerGekuerzt]

/-- § 553b Abs 2 (Anspruch): Ist der Schiffer bei Verteidigung des Schiffes zu Schaden gekommen, so hat er überdies Anspruch auf eine angemessene Belohnung (`ja`); sonst `offen`.
    @key p553b/abs2 -/
def belohnungAnspruch (beiVerteidigungDesSchiffes zuSchadenGekommen : Wertung) : Wertung := nurJa (Wertung.und beiVerteidigungDesSchiffes zuSchadenGekommen)

/-- § 553b Abs 2 (Betrag): Die Belohnung ist ‚angemessen, erforderlichenfalls von dem Richter zu bestimmen‘. Dass eine vereinbarte Belohnung vorgeht, sagt der Text nicht. Das Modell übernimmt daher den richterlich bestimmten Betrag; einen vereinbarten Betrag (Cent) nur, wenn er feststehend angemessen ist (Eingabe ‚vereinbarte Belohnung angemessen‘ = `ja`, Voreinstellung offen) und kein richterlich bestimmter vorliegt; sonst ist kein Betrag bestimmt (`none`).
    @key p553b/abs2 -/
def belohnungBetrag (vereinbartCent richterlichCent : Option Nat) (vereinbarungAngemessen : Wertung := .offen) : Option Nat :=
  match richterlichCent with
  | some b => some b
  | none => if vereinbarungAngemessen = .ja then vereinbartCent else none

/-- **Befund (§ 553b Abs 2):** Anspruch feststehend genau bei Verteidigung und Schaden; sonst offen. Ein richterlich bestimmter Betrag gilt immer; ein vereinbarter nur, wenn kein richterlicher vorliegt und er feststehend angemessen ist. Ein vereinbarter, nicht feststehend angemessener Betrag wird nie als Ergebnis geliefert. -/
theorem belohnung_gdw (v s : Wertung) (a b : Option Nat) (w : Wertung) :
    (belohnungAnspruch v s = .ja ↔ v = .ja ∧ s = .ja) ∧ belohnungAnspruch v s ≠ .nein ∧
    (b.isSome → belohnungBetrag a b w = b) ∧ (b = none → w = .ja → belohnungBetrag a b w = a) ∧
    (w ≠ .ja → b = none → belohnungBetrag a b w = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · cases v <;> cases s <;> simp [belohnungAnspruch, nurJa, Wertung.und]
  · cases v <;> cases s <;> simp [belohnungAnspruch, nurJa, Wertung.und]
  · intro h; cases b <;> simp_all [belohnungBetrag]
  · intro h hw; subst h; simp [belohnungBetrag, hw]
  · intro hw h; subst h; simp [belohnungBetrag, hw]

/-! ## § 553c: Ausschluss -/

/-- § 553c: Auf den Schiffer, der die Krankheit oder Verletzung durch eine strafbare Handlung sich zugezogen oder den Dienst widerrechtlich verlassen hat, finden die §§ 553 bis 553b keine Anwendung: Bei einem der beiden (`ja`: ausgeschlossen); stehen beide feststehend nicht vor (`nein`), gilt der Ausschluss nicht; sonst `offen`.
    @key p553c/t1 -/
def ausgeschlossen (strafbareHandlung dienstWiderrechtlichVerlassen : Wertung) : Wertung := Wertung.oder strafbareHandlung dienstWiderrechtlichVerlassen

/-- **Befund (§ 553c):** Ausgeschlossen feststehend genau bei einem der beiden Gründe; nicht ausgeschlossen, wenn beide feststehend fehlen. -/
theorem ausschluss_gdw (a b : Wertung) :
    (ausgeschlossen a b = .ja ↔ a = .ja ∨ b = .ja) ∧ (ausgeschlossen a b = .nein ↔ a = .nein ∧ b = .nein) := by
  cases a <;> cases b <;> simp [ausgeschlossen, Wertung.oder]

/-- Die Kostenpflicht des Reeders nach § 553 unter Beachtung des Ausschlusses des § 553c: Bei Ausschluss `nein`; ohne Ausschluss das Ergebnis des § 553; bei offenem Ausschluss kann das Ergebnis höchstens `nein` oder `offen` sein.
    @key p553c/t1 -/
def reederTraegtKostenGesamt (ausschluss ergebnisNach553 : Wertung) : Wertung :=
  match ausschluss with
  | .ja => .nein
  | .nein => ergebnisNach553
  | .offen => if ergebnisNach553 = .nein then .nein else .offen

/-- **Befund (§ 553c):** Die Pflicht besteht feststehend genau, wenn der Ausschluss feststehend fehlt und § 553 sie ergibt; der Ausschluss macht sie feststehend zu ‚nein‘. -/
theorem gesamt_gdw (a e : Wertung) :
    (reederTraegtKostenGesamt a e = .ja ↔ a = .nein ∧ e = .ja) ∧ (a = .ja → reederTraegtKostenGesamt a e = .nein) := by
  cases a <;> cases e <;> simp [reederTraegtKostenGesamt]

/-- § 553b Abs 1 Satz 1 (Bezug der Heuer): Der erkrankte oder verletzte Schiffer bezieht die Heuer bis zum Grenztag (`liegtVorHeuerGrenztag`); der Ausschluss des § 553c (strafbare Handlung, widerrechtliches Verlassen) nimmt den Anspruch (`nein`, wie bei § 553 Abs 1). Ist der Schiffer nicht erkrankt oder verletzt, sagt Satz 1 nichts (`offen`). Der Grenztag selbst und die Tage danach sind `offen`.
    @key p553b/abs1/satz1 -/
def beziehtHeuer (erkranktOderVerletzt : Bool) (ausschluss : Wertung) (reiseAngetreten : Bool) (einstellungDesDienstes verlaesstSchiff tag : Datum) : Wertung :=
  if erkranktOderVerletzt then reederTraegtKostenGesamt ausschluss (liegtVorHeuerGrenztag reiseAngetreten einstellungDesDienstes verlaesstSchiff tag) else .offen

/-- **Befund (§ 553b Abs 1 Satz 1):** Der Bezug besteht feststehend nur beim erkrankten oder verletzten Schiffer, vor dem Grenztag und wenn der Ausschluss des § 553c feststehend fehlt; bei feststehendem Ausschluss nicht (sofern erkrankt oder verletzt); sonst offen. -/
theorem heuerbezug_voraussetzungen (k : Bool) (a : Wertung) (r : Bool) (e v t : Datum) :
    (beziehtHeuer k a r e v t = .ja ↔ k = true ∧ a = .nein ∧ t.toTag < (heuerBezugBis r e v).toTag) ∧
    (k = true → a = .ja → beziehtHeuer k a r e v t = .nein) ∧
    (k = false → beziehtHeuer k a r e v t = .offen) := by
  refine ⟨?_, ?_, ?_⟩
  · cases k
    · simp [beziehtHeuer]
    · have h1 := (heuerbezug_gdw r e v t).1
      simp only [beziehtHeuer, ite_true, true_and]
      by_cases ht : t.toTag < (heuerBezugBis r e v).toTag
      · have hl : liegtVorHeuerGrenztag r e v t = .ja := h1.mpr ht
        rw [hl]; cases a <;> simp [reederTraegtKostenGesamt, ht]
      · have hl : liegtVorHeuerGrenztag r e v t ≠ .ja := fun h => ht (h1.mp h)
        have hn : liegtVorHeuerGrenztag r e v t ≠ .nein := (heuerbezug_gdw r e v t).2.1
        cases hh : liegtVorHeuerGrenztag r e v t
        · exact absurd hh hl
        · exact absurd hh hn
        · cases a <;> simp [reederTraegtKostenGesamt, ht]
  · intro hk ha; subst hk; subst ha; simp [beziehtHeuer, reederTraegtKostenGesamt]
  · intro hk; subst hk; simp [beziehtHeuer]

/-- § 553 Abs 8 (Fürsorge nach dem Verlassen, zusammen): Die Krankenfürsorge besteht im Ausland nach dem Verlassen des Schiffes fort (`ja`), wenn Satz 1 gilt (Ausland, Verlassen wegen der Krankheit feststehend), die Ausnahme des Abs 1 Satz 2 feststehend nicht vorliegt, der Ausschluss des § 553c feststehend fehlt und keiner der beiden Endgründe des Satzes 2 (26 Wochen, Rückkehr) eingetreten ist. Eine feststehende Ausnahme ergibt `nein` (die Verpflichtung des Reeders tritt dann nicht ein), ein feststehender Endgrund oder Ausschluss ergibt `nein`, wenn Satz 1 gilt; sonst `offen`.
    @key p553/abs8 -/
def fuersorgeNachVerlassenBesteht (imAusland : Bool) (musstWegenKrankheitVerlassen ausnahme ausschluss : Wertung)
    (verlassen tag : Datum) (rueckkehr : Option Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  match Wertung.und (fuersorgeNachVerlassenImAusland imAusland musstWegenKrankheitVerlassen) (Wertung.nicht ausnahme) with
  | .ja => reederTraegtKostenGesamt ausschluss (nichtDurchEndgrundBeendet verlassen tag rueckkehr r)
  | .nein => .nein
  | .offen => .offen

/-- **Befund (§ 553 Abs 8):** Das Ergebnis `ja` setzt Satz 1 (Ausland, Verlassen wegen der Krankheit), fehlende Ausnahme, fehlenden Ausschluss und fehlende Endgründe voraus; ohne Aufenthalt im Ausland und ohne feststehende Ausnahme sagt Abs 8 nichts (`offen`); eine feststehende Ausnahme ergibt `nein`. -/
theorem fuersorge_nach_verlassen_voraussetzungen (a : Bool) (m x s : Wertung) (v t : Datum) (rk : Option Datum) (r : Regel) :
    (fuersorgeNachVerlassenBesteht a m x s v t rk r = .ja ↔
      a = true ∧ m = .ja ∧ x = .nein ∧ s = .nein ∧ nichtDurchEndgrundBeendet v t rk r = .ja) ∧
    (a = false → x ≠ .ja → fuersorgeNachVerlassenBesteht a m x s v t rk r = .offen) ∧
    (x = .ja → fuersorgeNachVerlassenBesteht a m x s v t rk r = .nein) := by
  refine ⟨?_, ?_, ?_⟩
  · cases a <;> cases m <;> cases x <;> cases s <;> cases hh : nichtDurchEndgrundBeendet v t rk r <;>
      simp [fuersorgeNachVerlassenBesteht, fuersorgeNachVerlassenImAusland, nurJa, Wertung.und, Wertung.nicht, reederTraegtKostenGesamt, hh]
  · intro h hx; subst h; cases m <;> cases x <;> simp_all [fuersorgeNachVerlassenBesteht, fuersorgeNachVerlassenImAusland, Wertung.und, Wertung.nicht]
  · intro hx; subst hx; cases a <;> cases m <;> simp [fuersorgeNachVerlassenBesteht, fuersorgeNachVerlassenImAusland, nurJa, Wertung.und, Wertung.nicht]

theorem gesamt_beispiele :
    reederTraegtKostenGesamt (ausgeschlossen .nein .nein) (reederTraegtKosten .ja .ja .ja .nein) = .ja ∧
    reederTraegtKostenGesamt (ausgeschlossen .ja .nein) (reederTraegtKosten .ja .ja .ja .nein) = .nein ∧
    reederTraegtKostenGesamt (ausgeschlossen .nein .offen) (reederTraegtKosten .ja .ja .ja .nein) = .offen ∧
    reederTraegtKostenGesamt (ausgeschlossen .offen .nein) (reederTraegtKosten .ja .ja .ja .ja) = .nein ∧
    heuerGekuerzt true = .nein ∧ beziehtHeuer true .nein false ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 4⟩ = .ja ∧
    belohnungBetrag (some 100) (some 200) = some 200 ∧ belohnungBetrag (some 100) (some 200) .ja = some 200 ∧ belohnungBetrag none (some 200) = some 200 ∧
    belohnungBetrag (some 100) none = none ∧ belohnungBetrag (some 100) none .nein = none ∧ belohnungBetrag (some 100) none .ja = some 100 ∧
    belohnungBetrag none none = none ∧ belohnungBetrag none none .ja = none ∧
    anspruchNach553a .nein .nein .freieRueckbefoerderung = .ja ∧ anspruchNach553a .nein .nein .beides = .nein ∧
    anspruchNach553a .ja .nein .entsprechendeVerguetung = .offen ∧ anspruchNach553a .offen .nein .entsprechendeVerguetung = .offen ∧
    fuersorgeUmfasst .verpflegung = .ja ∧ fuersorgeUmfasst (.arzneiOderHeilmittel .offen) = .offen ∧ fuersorgeUmfasst (.arzneiOderHeilmittel .ja) = .ja ∧
    schifferHatWahl true true = .ja ∧ schifferHatWahl true false = .offen ∧ krankenanstaltBerechtigt true = .ja ∧ krankenanstaltBerechtigt false = .offen ∧
    sollKrankenanstaltspflege .nr3 = .offen ∧ sollKrankenanstaltspflege .nr4 = .ja ∧
    aufnahmeOhneZustimmungZulaessig true false .nein = .nein ∧ aufnahmeOhneZustimmungZulaessig true false .ja = .offen ∧
    aufnahmeOhneZustimmungZulaessig true true .nein = .offen ∧ aufnahmeOhneZustimmungZulaessig false false .nein = .offen ∧
    ueberweisungBefugt .ja .nein .nein = .ja ∧ ueberweisungBefugt .nein .nein .nein = .offen ∧
    ueberfuehrungBefugt true .ja .ja = .ja ∧ ueberfuehrungBefugt true .ja .offen = .offen ∧ ueberfuehrungBefugt false .ja .ja = .offen ∧
    anspruchVerwirkt true .nein = .ja ∧ anspruchVerwirkt true .ja = .offen ∧ anspruchVerwirkt false .nein = .offen ∧
    endetImInland true .nein false = .ja ∧ endetImInland true .ja false = .nein ∧ endetImInland true .ja true = .ja ∧
    endetImInland true .offen false = .offen ∧ endetImInland false .nein true = .offen ∧
    fuersorgeNachVerlassenImAusland true .ja = .ja ∧ fuersorgeNachVerlassenImAusland false .ja = .offen ∧
    endetBeiBetriebsunfall true true = .ja ∧ endetBeiBetriebsunfall true false = .offen ∧
    entscheidetVorlaeufig true .bundesministerFuerVerkehr = .ja ∧ entscheidetVorlaeufig false .bundesministerFuerVerkehr = .offen ∧
    entscheidetVorlaeufig true .andere = .offen ∧
    nichtVersicherteNochNichtBeendet .ja false ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 3⟩ = .ja ∧
    nichtVersicherteNochNichtBeendet .ja true ⟨2027, 1, 2⟩ ⟨2026, 1, 1⟩ ⟨2027, 7, 3⟩ = .nein ∧
    nichtVersicherteNochNichtBeendet .ja true ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 3⟩ = .ja ∧
    nichtVersicherteNochNichtBeendet .nein false ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 3⟩ = .offen := by decide +kernel

/-- Beispiele zu § 553b Abs 1 und § 553 Abs 8 (zusammen mit Ausnahme, Ausschluss und Endgründen). -/
theorem heuer_fuersorge_beispiele :
    beziehtHeuer true .nein false ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 5⟩ = .offen ∧ beziehtHeuer true .nein true ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .ja ∧
    beziehtHeuer true .nein true ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 20⟩ = .offen ∧
    beziehtHeuer false .nein true ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .offen ∧ beziehtHeuer true .ja true ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .nein ∧
    beziehtHeuer true .offen true ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .offen ∧
    fuersorgeNachVerlassenBesteht true .ja .nein .nein ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ none = .ja ∧
    fuersorgeNachVerlassenBesteht true .ja .nein .nein ⟨2027, 1, 2⟩ ⟨2027, 7, 6⟩ none = .nein ∧
    fuersorgeNachVerlassenBesteht true .ja .nein .nein ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ (some ⟨2027, 5, 1⟩) = .nein ∧
    fuersorgeNachVerlassenBesteht true .ja .ja .nein ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ none = .nein ∧
    fuersorgeNachVerlassenBesteht true .ja .nein .ja ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ none = .nein ∧
    fuersorgeNachVerlassenBesteht true .ja .nein .offen ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ none = .offen ∧
    fuersorgeNachVerlassenBesteht false .ja .nein .nein ⟨2027, 1, 2⟩ ⟨2027, 7, 6⟩ none = .offen ∧
    fuersorgeNachVerlassenBesteht true .offen .nein .nein ⟨2027, 1, 2⟩ ⟨2027, 5, 31⟩ none = .offen := by decide +kernel

end AustrianLawLean.UGB.SchifferKrankenfuersorge
