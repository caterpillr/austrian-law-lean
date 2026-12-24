import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.BesatzungSegelfertigkeitHaefen

/-!
# Seehandel: Entlassung des Schiffers, Heuer, Rückbeförderung, Kündigung und Schiffspart (§§ 545 bis 552 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 545 (`NOR12022076`), § 546 (`NOR12022077`), § 547 (`NOR12022078`), § 548 (`NOR12022079`), § 549 (`NOR12022080`), § 550 (`NOR12022081`), § 551 (`NOR12022082`), § 552 (`NOR12022083`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Schiffer‘ (Inkrafttreten laut RIS: 1. 3. 1939; § 545 am 15. 4. 1981, zuletzt geändert durch BGBl. Nr. 174/1981). **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 545 bis 552 trägt keinen Aufhebungs- und keinen Derogationsvermerk. § 548 verweist auf § 73 der Seemannsordnung (nicht gelesen). Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w, kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wann der Schiffer enthoben werden kann (§ 545), was er bei Entlassung wegen Untüchtigkeit, wegen eines Zufalls oder aus anderen Gründen an Heuer erhält (§§ 546 bis 548), wie die Heuer bei Bausch und Bogen und für einzelne Monate und Tage berechnet wird (§ 549), welche Ansprüche er bei Rückreise ohne Heimatshafen hat (§ 550), wann und wie er sich bei unbestimmter Anstellung entlassen lassen kann (§ 551) und wie seine Schiffspart übernommen wird (§ 552). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 545 UGB:**
  * § 545 Satz 1: „Der Schiffer kann, selbst wenn das Gegenteil vereinbart ist, vom Reeder jederzeit aus dieser Funktion enthoben werden.“
  * § 545 Satz 2: „Die Rechte aus dem Arbeitsvertrag werden hiedurch nicht berührt.“
* **§ 546 UGB:**
  * § 546: „Erfolgt die Entlassung, weil der Schiffer untüchtig befunden ist oder weil er seiner Pflicht nicht genügt, so erhält er nur dasjenige, was er von der Heuer einschließlich aller sonst bedungenen Vorteile bis dahin verdient hat.“
* **§ 547 UGB:**
  * § 547 Abs 1 Satz 1: „Wird ein Schiffer, der für eine bestimmte Reise angestellt ist, entlassen, weil die Reise wegen Krieg, Embargo oder Blockade, wegen eines Einfuhr- oder Ausfuhrverbots oder wegen eines anderen Schiff oder Ladung betreffenden Zufalls nicht angetreten oder fortgesetzt werden kann, so erhält er gleichfalls nur dasjenige, was er von der Heuer, einschließlich aller sonst bedungenen Vorteile, bis dahin verdient hat.“
  * § 547 Abs 1 Satz 2: „Dasselbe gilt, wenn ein auf unbestimmte Zeit angestellter Schiffer aus einem der angeführten Gründe entlassen wird, nachdem er die Ausführung einer bestimmten Reise übernommen hat.“
  * § 547 Abs 2 Satz 1: „Erfolgt in diesen Fällen die Entlassung während der Reise, so kann der Schiffer außerdem nach seiner Wahl entweder freie Rückbeförderung nach dem Hafen, wo er geheuert worden ist, oder eine entsprechende Vergütung beanspruchen.“
  * § 547 Abs 2 Satz 2: „Darüber hinaus hat er im Falle des Verlustes des Schiffes durch Schiffbruch Anspruch auf Entschädigung für jeden Tag der infolge des Schiffbruchs eingetretenen Arbeitslosigkeit in Höhe des Tagesbetrags seiner Heuer, jedoch höchstens bis zum Gesamtbetrage von zwei Monatsheuern.“
  * § 547 Abs 3: „Ein nach den Vorschriften dieses Gesetzbuchs begründeter Anspruch auf freie Rückbeförderung umfaßt auch den Unterhalt während der Reise sowie die Beförderung der Sachen des Schiffers.“
* **§ 548 UGB:**
  * § 548: „Wird ein Schiffer, der auf unbestimmte Zeit angestellt ist, aus anderen als den in den §§ 546, 547 angeführten Gründen entlassen, nachdem er die Ausführung einer bestimmten Reise übernommen hat, so erhält er außer demjenigen, was ihm nach den Vorschriften des § 547 gebührt, als Entschädigung noch die Heuer für einen Monat und für die nach § 73 der Seemannsordnung zu berechnende voraussichtliche Dauer seiner Reise nach dem Rückbeförderungshafen.“
* **§ 549 UGB:**
  * § 549 Satz 1: „War die Heuer nicht zeitweise, sondern in Bausch und Bogen für die ganze Reise bedungen, so wird in den Fällen der §§ 546 bis 548 die verdiente Heuer mit Rücksicht auf den vollen Heuerbetrag nach dem Verhältnisse der geleisteten Dienste sowie des etwa zurückgelegten Teiles der Reise bestimmt.“
  * § 549 Satz 2: „Zur Ermittelung der Heuer für einzelne Monate wird die durchschnittliche Dauer der Reise, einschließlich der Ladungs- und Löschungszeit, unter Berücksichtigung der Beschaffenheit des Schiffes in Ansatz gebracht und danach die Heuer für die einzelnen Monate berechnet.“
  * § 549 Satz 3: „Bei Berechnung der Heuer für einzelne Tage wird der Monat zu dreißig Tagen gerechnet.“
* **§ 550 UGB:**
  * § 550: „Endet die Rückreise des Schiffes nicht in dem Heimatshafen und war der Schiffer für die Ausreise und die Rückreise oder auf unbestimmte Zeit angestellt, so hat der Schiffer Anspruch auf freie Rückbeförderung nach dem Hafen, wo er geheuert worden ist, und auf Fortbezug der Heuer während der Reise oder nach seiner Wahl auf eine entsprechende Vergütung.“
* **§ 551 UGB:**
  * § 551 Abs 1: „Der Schiffer, welcher auf unbestimmte Zeit angestellt ist, muß, sobald er eine Reise angetreten hat, im Dienste verbleiben, bis das Schiff in den Heimatshafen oder in einen inländischen Hafen zurückgekehrt und die Entlöschung erfolgt ist.“
  * § 551 Abs 2 Satz 1: „Er kann jedoch seine Entlassung fordern, wenn seit der ersten Abreise zwei oder drei Jahre verflossen sind, je nachdem sich das Schiff zur Zeit der Kündigung in einem europäischen oder in einem außereuropäischen Hafen befindet.“
  * § 551 Abs 2 Satz 2: „Er hat in einem solchen Falle dem Reeder die zu seiner Ersetzung erforderliche Zeit zu gewähren und den Dienst inzwischen fortzusetzen, jedenfalls die laufende Reise zu beendigen.“
  * § 551 Abs 3: „Ordnet der Reeder sofort nach der Kündigung die Rückreise an, so ist der Schiffer verpflichtet, das Schiff zurückzuführen.“
* **§ 552 UGB:**
  * § 552 Satz 1: „Die Schiffspart, mit welcher der Schiffer auf Grund einer mit den übrigen Reedern getroffenen Vereinbarung als Mitreeder an dem Schiffe beteiligt ist, ist im Falle seiner unfreiwilligen Entlassung auf sein Verlangen von den Mitreedern gegen Auszahlung des durch Sachverständige zu bestimmenden Schätzungswerts zu übernehmen.“
  * § 552 Satz 2: „Dieses Recht des Schiffers erlischt, wenn er die Erklärung, davon Gebrauch zu machen, ohne Grund verzögert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 545, § 546, § 547, § 548, § 549, § 550, § 551 und § 552 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §545“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 545 Satz 1 spricht von der Enthebung ‚aus dieser Funktion‘, die §§ 546 bis 549 von der ‚Entlassung‘. Ob die Enthebung die Beendigung des Arbeitsverhältnisses ist oder nur die Entziehung der Funktion, sagt der Text nicht; § 545 Satz 2 sagt, die Rechte aus dem Arbeitsvertrag würden ‚hiedurch nicht berührt‘, während §§ 546 bis 548 bei der Entlassung die Heuer auf das Verdiente beschränken. Das Modell stellt beide Aussagen nebeneinander und verbindet sie nicht (die Enthebung selbst ist keine Entlassung im Sinn der §§ 546 bis 548).
* § 546 knüpft an ‚untüchtig befunden‘ und ‚seiner Pflicht nicht genügt‘; wer befindet und welcher Pflicht, sagt der Text nicht (Wertung). § 547 Abs 1 nennt Krieg, Embargo, Blockade, Ein- oder Ausfuhrverbot und ‚einen anderen Schiff oder Ladung betreffenden Zufall‘: Das Modell fasst die Gründe als Wertung zusammen.
* § 547 Abs 2 Satz 1 sagt ‚nach seiner Wahl entweder … oder‘: die beiden Ansprüche stehen nebeneinander, nicht zusammen (die Wahl beider ist ‚nein‘). § 547 Abs 2 Satz 2 sagt ‚Tagesbetrag seiner Heuer‘; ob der Tagesbetrag ein Dreißigstel der Monatsheuer ist (§ 549 Satz 3), sagt § 547 nicht ausdrücklich: Das Modell nimmt den Tagesbetrag als Eingabe; die Dreißigstel-Rechnung ist in § 549 Satz 3 geregelt und wird nur dort verwendet. ‚Darüber hinaus‘ lässt offen, ob die Entschädigung neben der Vergütung nach Satz 1 oder anstelle von ihr zusteht; das Modell rechnet nur die Entschädigung.
* § 548 spricht von ‚der Heuer für einen Monat und für die nach § 73 der Seemannsordnung zu berechnende voraussichtliche Dauer seiner Reise nach dem Rückbeförderungshafen‘. Ob die Dauer in Tagen oder Monaten gerechnet wird und ob ‚die Heuer für einen Monat und für die … Dauer‘ zwei Beträge nennt (Monat und Dauer) oder einen (die Dauer, mindestens ein Monat), sagt der Text nicht; § 73 der Seemannsordnung ist nicht gelesen. Das Modell entscheidet das nicht, sondern gibt beide Lesarten als Spanne an (`Spanne548`: unten ‚die Dauer, mindestens ein Monat‘, oben ‚ein Monat und die Dauer‘, die Tage nach § 549 Satz 3 mit dreißig Tagen je Monat); die Dauer ist eine Eingabe. Satz `entschaedigung_548_beispiele` zeigt den Unterschied an einem Beispiel.
* § 549 Satz 1 nennt ‚das Verhältnis der geleisteten Dienste sowie des etwa zurückgelegten Teiles der Reise‘ ohne Formel; wie die beiden Verhältnisse zusammenwirken, sagt der Text nicht: Das Modell nimmt das maßgebende Verhältnis als Eingabe (ein Teil des Ganzen, höchstens 1). Satz 2 setzt die ‚durchschnittliche Dauer der Reise‘ in Ansatz, ohne zu sagen, wie ein Bruchteil eines Monats gerechnet wird: Das Modell rechnet die Dauer in ganzen Monaten (Eingabe) und die Monatsheuer als Bruch. Satz 3 gilt dem Wortlaut nach ‚bei Berechnung der Heuer für einzelne Tage‘; ob er auch außerhalb der Fälle der §§ 546 bis 548 gilt, sagt der Text nicht.
* § 550 sagt ‚auf freie Rückbeförderung … und auf Fortbezug der Heuer während der Reise oder nach seiner Wahl auf eine entsprechende Vergütung‘: Ob die Vergütung nur an die Stelle des Fortbezugs der Heuer oder auch an die der Rückbeförderung tritt, sagt der Wortlaut nicht. Das Modell sagt ‚nein‘ nur zur gleichzeitigen Wahl von Fortbezug und Vergütung und lässt die gleichzeitige Wahl von Rückbeförderung und Vergütung offen.
* § 551 Abs 2 Satz 1 sagt ‚seit der ersten Abreise zwei oder drei Jahre verflossen‘ und knüpft die Dauer an den Hafen ‚zur Zeit der Kündigung‘. Das Modell rechnet die Zeit vom Tag der ersten Abreise nach Jahrestagen (der letzte Tag ist der Tag der gleichen Zahl; fehlt er, der letzte Tag des Monats) und nimmt an, dass der Anspruch am Tag nach dem Ablauf besteht. Ob ein Ende auf einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag verschoben wird, ordnet das UGB nicht an; die Verschiebung nach dem Übereinkommen über die Berechnung von Fristen dient für Fristen, innerhalb derer eine Handlung vorzunehmen ist, ob sie auch für den Beginn eines Rechts gilt, ist offen. Für die Frage, ob die Zeit verflossen ist (`zweiOderDreiJahreVerflossen`), gibt das Modell `ja` erst nach dem spätesten, `nein` bis zum rechnerischen Ende und dazwischen `offen`. Das Recht nach Satz 1 (`entlassungFordernKann`) besteht feststehend, wenn die Zeit feststehend verflossen ist; davor sagt Satz 1 nichts (nicht geregelt, nie ‚nein‘): ‚wenn … verflossen sind‘ nennt eine hinreichende, nicht die einzige Bedingung, und ob der Schiffer vorher (etwa nach Abs 1 oder vereinbart) entlassen werden kann, sagt Satz 1 nicht. Satz 1 gilt für den nach Abs 1 auf unbestimmte Zeit angestellten Schiffer, der eine Reise angetreten hat (Pflichteingaben); fehlt eine der beiden Voraussetzungen, sagt Satz 1 nichts (nicht geregelt). ‚Europäischer Hafen‘ regelt das Modul zu § 483 (Paket 10): Das Modell übernimmt dessen Wertung.
* § 551 Abs 2 Satz 2 sagt ‚die zu seiner Ersetzung erforderliche Zeit‘ und ‚jedenfalls die laufende Reise‘; die erforderliche Zeit nennt keine Zahl (Wertung). Satz 2 gilt nur ‚in einem solchen Falle‘, also wenn der Schiffer seine Entlassung nach Satz 1 fordert (Pflichteingabe ‚Entlassung nach Satz 1 gefordert‘; sonst nicht geregelt). Nach Ablauf der erforderlichen Zeit sagt der Text nichts mehr (nicht geregelt, nicht ‚nein‘): ‚inzwischen‘ begrenzt die Pflicht, ordnet aber keine Freiheit an, wie das ‚bis‘ in Abs 1. § 551 Abs 3 sagt ‚sofort nach der Kündigung‘: keine Frist (Wertung).
* § 552 Satz 1 sagt ‚auf sein Verlangen‘ und ‚unfreiwilligen Entlassung‘ ohne Frist; Satz 2 lässt das Recht erlöschen, wenn er die Erklärung ‚ohne Grund verzögert‘: keine Zahl von Tagen; ob die Verzögerung ohne Grund ist, ist eine Wertung. Wer die Sachverständigen bestimmt und wie der Schätzwert ermittelt wird, sagt der Text nicht (nicht modelliert).

## Befunde

* **Enthebung (`enthebbar_gdw`, `gegenteil_unerheblich`):** Der Schiffer kann jederzeit enthoben werden, auch wenn das Gegenteil vereinbart ist.
* **Heuer bei Entlassung (`verdiente_heuer_gdw`, `verdiente_heuer_beispiele`):** Bei Untüchtigkeit oder Pflichtverletzung und bei Zufall erhält er nur die verdiente Heuer (bei unbestimmter Anstellung beim Zufall erst nach Übernahme einer Reise); aus anderen Gründen bei unbestimmter Anstellung nach Übernahme einer Reise gerade nicht nur diese, sondern eine Entschädigung dazu.
* **Entschädigung (`schiffbruch_gedeckelt`, `schiffbruch_grenzen`, `entschaedigung_548_beispiele`):** Die Entschädigung nach Schiffbruch beträgt Tagesbetrag mal Tage, höchstens zwei Monatsheuern (beidseitig); die Entschädigung nach § 548 liegt zwischen der Heuer für die Dauer (mindestens ein Monat) und einer Monatsheuer plus der Heuer für die Dauer (die Lesart entscheidet das Modell nicht).
* **Berechnung der Heuer (`bausch_beispiele`, `tagesheuer_dreissig`):** Bei Bausch und Bogen nach dem Verhältnis; für Tage ein Dreißigstel der Monatsheuer.
* **Rückbeförderung (`wahl_gdw`, `rueckbefoerderung_beispiele`, `anspruch_550_gdw`):** Rückbeförderung oder Vergütung nach Wahl, nicht beides; bei Rückreise ohne Heimatshafen Anspruch auf Rückbeförderung und Fortbezug oder Vergütung.
* **Kündigung (`entlassung_fordern_beispiele`, `entlassung_fordern_voraussetzungen`, `entlassung_fordern_nie_nein`, `bleibt_im_dienst_gdw`):** Nach zwei Jahren bei europäischem, drei Jahren bei außereuropäischem Hafen; bei offenem Hafen `offen`, solange die Ergebnisse auseinandergehen; Fristende an Wochenende und Feiertag beidseitig. Das Recht nach Satz 1 besteht feststehend oder ist nicht geregelt, nie ‚nein‘ (`entlassung_fordern_nie_nein`), und braucht Anstellung auf unbestimmte Zeit und Reiseantritt; die Pflicht nach Satz 2 gilt nur bei Entlassung nach Satz 1 und endet nach der erforderlichen Zeit nicht mit ‚nein‘, sondern ist dann nicht geregelt.
* **Schiffspart (`schiffspart_gdw`, `erloschen_gdw`):** Übernahme auf Verlangen bei unfreiwilliger Entlassung gegen den Schätzungswert; erloschen bei Verzögerung ohne Grund.

**Annahmen:**
* Beträge in ganzen Cent; Heuer als Bruch von Cent (kein Runden, der Text sagt nichts zum Runden). Tage als Kalendertage; Jahresfristen nach Jahrestagen; das Fristende nach Art 5 EuFrÜb (`Grundlagen.Fristende`, Karfreitag offen). Tatsachen (Anstellungsart, Übernahme einer Reise, Entlassung während der Reise) sind Pflichteingaben; unbestimmte Rechtsbegriffe (untüchtig, Zufall, Pflichtverletzung, unfreiwillig, ohne Grund, erforderliche Zeit, sofort) sind Wertungen mit Voreinstellung ‚offen‘.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf (formell geltend, selten angewendet).

## Nicht modelliert

* Die Rechte aus dem Arbeitsvertrag im Einzelnen (Arbeitsvertragsrecht, Seemannsordnung), § 73 der Seemannsordnung und die Berechnung der Dauer der Rückreise, die Bestimmung der Sachverständigen und des Schätzungswerts bei der Schiffspart, die Rechtsfolgen einer unterlassenen Übernahme und das Verhältnis der Mitreeder untereinander (siehe das Modul zu Reeder und Reederei, Paket 10).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 545 bis 552 UGB (Seehandel: Enthebung und Entlassung des Schiffers, verdiente Heuer, Rückbeförderung oder Vergütung, Entschädigung nach Schiffbruch und nach § 548, Heuer für Monate und Tage, Kündigung nach zwei oder drei Jahren, Übernahme der Schiffspart) | `enthebbar_gdw`, `gegenteil_unerheblich`, `verdiente_heuer_gdw`, `schiffbruch_gedeckelt`, `schiffbruch_grenzen`, `wahl_gdw`, `tagesheuer_dreissig`, `anspruch_550_gdw`, `bleibt_im_dienst_gdw`, `entlassung_fordern_beispiele`, `schiffspart_gdw`, `erloschen_gdw`

namespace AustrianLawLean.UGB.SchifferEntlassungHeuer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.BesatzungSegelfertigkeitHaefen (Meer europaeischerHafen)

/-! ## Bausteine: Bruchbeträge in Cent und Zeiträume bis zum Ablauf -/

/-- Ein Betrag als Bruch von Cent (Zähler durch Nenner), ohne Runden: `zaehlerCent / nenner` Cent. Der Nenner ist nicht null, wo ein Betrag bestimmt ist. -/
structure Betrag where
  zaehlerCent : Nat
  nenner : Nat
  deriving DecidableEq, Repr

namespace Betrag

/-- Das `k`-fache eines Betrags. -/
def mal (b : Betrag) (k : Nat) : Betrag := ⟨b.zaehlerCent * k, b.nenner⟩

/-- Die Summe zweier Beträge. -/
def plus (a b : Betrag) : Betrag := ⟨a.zaehlerCent * b.nenner + b.zaehlerCent * a.nenner, a.nenner * b.nenner⟩

/-- Zwei Beträge sind gleich (Kreuzmultiplikation). -/
def gleich (a b : Betrag) : Bool := a.zaehlerCent * b.nenner == b.zaehlerCent * a.nenner

/-- Der erste Betrag ist höchstens so groß wie der zweite (Kreuzmultiplikation, Nenner nicht null). -/
def hoechstens (a b : Betrag) : Bool := decide (a.zaehlerCent * b.nenner ≤ b.zaehlerCent * a.nenner)

/-- Der größere von zwei Beträgen (bei gleichem Wert der zweite). -/
def groesser (a b : Betrag) : Betrag := if hoechstens a b then b else a

end Betrag

/-- `ja` für einen Anspruch, der bis zum Ablauf eines Zeitraums besteht, der rechnerisch am `rechnerischesEnde` endet: `ja` bis zum rechnerischen Ende einschließlich (früheste Lesart: keine Verschiebung), `nein` nach dem spätesten möglichen Ende (verschoben nach der Regel `r`, Voreinstellung Art 5 EuFrÜb, Karfreitag offen), dazwischen `offen`: Ob ein Ende auf einem freien Tag auf den nächsten Werktag rückt, ordnen die Vorschriften dieses Moduls nicht an. -/
def anspruchBisAblauf (rechnerischesEnde tag : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  if tag.toTag ≤ rechnerischesEnde.toTag then .ja
  else if (r.ende (argKalender .offen) rechnerischesEnde.toTag).spaet < tag.toTag then .nein
  else .offen

/-- `ja` für ein Recht, das nach dem Ablauf eines Zeitraums entsteht, der rechnerisch am `rechnerischesEnde` endet: das Gegenstück zu `anspruchBisAblauf` (`nein` bis zum rechnerischen Ende, `ja` nach dem spätesten möglichen Ende, dazwischen `offen`). -/
def rechtNachAblauf (rechnerischesEnde tag : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.nicht (anspruchBisAblauf rechnerischesEnde tag r)

/-- Zwei Lesarten zum selben Ergebnis: stimmen sie überein, steht es fest, sonst ist es `offen`. -/
def lesartenGleich (a b : Wertung) : Wertung := if a = b then a else .offen

/-! ## § 545: Enthebung -/

/-- § 545 Satz 1: Der Schiffer kann, selbst wenn das Gegenteil vereinbart ist, vom Reeder jederzeit aus dieser Funktion enthoben werden: Für den Schiffer (`ja`), gleichgültig, was vereinbart ist; für jede andere Person sagt § 545 nichts (`offen`).
    @key p545/t1/satz1 -/
def enthebbar (istSchiffer : Bool) (_gegenteilVereinbart : Bool) : Wertung := if istSchiffer then .ja else .offen

/-- **Befund (§ 545 Satz 1):** Enthebbar feststehend genau für den Schiffer; für andere offen, nie ‚nein‘. -/
theorem enthebbar_gdw (s g : Bool) : (enthebbar s g = .ja ↔ s = true) ∧ enthebbar s g ≠ .nein := by
  cases s <;> simp [enthebbar]

/-- **Befund (§ 545 Satz 1):** Eine Vereinbarung des Gegenteils ändert nichts. -/
theorem gegenteil_unerheblich (s : Bool) : enthebbar s true = enthebbar s false := rfl

/-- § 545 Satz 2: Die Rechte aus dem Arbeitsvertrag werden hierdurch (durch die Enthebung) nicht berührt (`nein`: nicht berührt), wenn der Schiffer enthoben wird; sonst `offen`.
    @key p545/t1/satz2 -/
def arbeitsvertragRechteBeruehrt (enthobenAusFunktion : Bool) : Wertung := if enthobenAusFunktion then .nein else .offen

/-! ## §§ 546 bis 548: Heuer bei Entlassung -/

/-- Die Anstellung des Schiffers. -/
inductive Anstellung where
  | fuerBestimmteReise
  | aufUnbestimmteZeit
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Entlassung. -/
structure Entlassung where
  anstellung : Anstellung
  /-- Hat der auf unbestimmte Zeit Angestellte die Ausführung einer bestimmten Reise übernommen? -/
  reiseUebernommen : Bool
  /-- Erfolgt die Entlassung, weil der Schiffer untüchtig befunden ist oder seiner Pflicht nicht genügt (§ 546)? -/
  untuechtigOderPflichtverletzung : Wertung := .offen
  /-- Erfolgt die Entlassung, weil die Reise wegen Krieg, Embargo, Blockade, Ein- oder Ausfuhrverbot oder eines anderen Zufalls nicht angetreten oder fortgesetzt werden kann (§ 547)? -/
  reiseVerhindertDurchZufall : Wertung := .offen
  deriving DecidableEq, Repr

/-- §§ 546, 547 Abs 1 und 548 (Heuer): Bei Entlassung wegen Untüchtigkeit oder Pflichtverletzung erhält der Schiffer nur die bis dahin verdiente Heuer samt Vorteilen (`ja`); ebenso bei Entlassung wegen eines Zufalls, wenn er für eine bestimmte Reise angestellt ist oder auf unbestimmte Zeit angestellt und die Reise übernommen hat (`ja`); wird ein auf unbestimmte Zeit Angestellter nach Übernahme einer Reise aus anderen Gründen entlassen, erhält er nicht nur diese (`nein`: § 548 gibt eine Entschädigung dazu); sonst `offen`.
    @key p546/t1, p547/abs1/satz1, p547/abs1/satz2 -/
def erhaeltNurVerdienteHeuer (e : Entlassung) : Wertung :=
  if e.untuechtigOderPflichtverletzung = .ja then .ja
  else if e.reiseVerhindertDurchZufall = .ja then
    (match e.anstellung with
      | .fuerBestimmteReise => .ja
      | .aufUnbestimmteZeit => if e.reiseUebernommen then .ja else .offen)
  else if e.untuechtigOderPflichtverletzung = .nein && e.reiseVerhindertDurchZufall = .nein then
    (match e.anstellung with
      | .aufUnbestimmteZeit => if e.reiseUebernommen then .nein else .offen
      | .fuerBestimmteReise => .offen)
  else .offen

/-- § 548: Wird ein auf unbestimmte Zeit angestellter Schiffer aus anderen als den in §§ 546 und 547 angeführten Gründen entlassen, nachdem er die Ausführung einer bestimmten Reise übernommen hat, so erhält er außer dem, was ihm nach § 547 gebührt, als Entschädigung noch die Heuer für einen Monat und für die voraussichtliche Dauer seiner Reise nach dem Rückbeförderungshafen (`ja`); sonst `offen`.
    @key p548/t1 -/
def hatEntschaedigungNach548 (e : Entlassung) : Wertung :=
  if e.anstellung = .aufUnbestimmteZeit && e.reiseUebernommen && e.untuechtigOderPflichtverletzung = .nein && e.reiseVerhindertDurchZufall = .nein
  then .ja else .offen

/-- **Befund (§§ 546 bis 548):** Feststehend nur die verdiente Heuer genau bei Untüchtigkeit oder Pflichtverletzung, bei Zufall (bestimmte Reise oder unbestimmte Anstellung mit übernommener Reise); feststehend nicht nur diese genau bei unbestimmter Anstellung mit übernommener Reise ohne beide Gründe; dann (und nur dann) die Entschädigung nach § 548. -/
theorem verdiente_heuer_gdw (e : Entlassung) :
    (erhaeltNurVerdienteHeuer e = .ja ↔
      e.untuechtigOderPflichtverletzung = .ja ∨
        (e.reiseVerhindertDurchZufall = .ja ∧ (e.anstellung = .fuerBestimmteReise ∨ e.reiseUebernommen = true))) ∧
    (erhaeltNurVerdienteHeuer e = .nein ↔
      e.untuechtigOderPflichtverletzung = .nein ∧ e.reiseVerhindertDurchZufall = .nein ∧ e.anstellung = .aufUnbestimmteZeit ∧ e.reiseUebernommen = true) ∧
    (hatEntschaedigungNach548 e = .ja ↔ erhaeltNurVerdienteHeuer e = .nein) := by
  obtain ⟨a, r, u, z⟩ := e
  cases a <;> cases r <;> cases u <;> cases z <;> simp [erhaeltNurVerdienteHeuer, hatEntschaedigungNach548]

/-- Beispiel für eine Entlassung auf unbestimmte Zeit mit übernommener Reise, ohne Grund nach §§ 546 oder 547. -/
def beispielEntlassung : Entlassung :=
  { anstellung := .aufUnbestimmteZeit, reiseUebernommen := true, untuechtigOderPflichtverletzung := .nein, reiseVerhindertDurchZufall := .nein }

theorem verdiente_heuer_beispiele :
    erhaeltNurVerdienteHeuer beispielEntlassung = .nein ∧ hatEntschaedigungNach548 beispielEntlassung = .ja ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with untuechtigOderPflichtverletzung := .ja } = .ja ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with reiseVerhindertDurchZufall := .ja } = .ja ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with reiseVerhindertDurchZufall := .ja, reiseUebernommen := false } = .offen ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with anstellung := .fuerBestimmteReise, reiseVerhindertDurchZufall := .ja } = .ja ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with reiseUebernommen := false } = .offen ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with anstellung := .fuerBestimmteReise } = .offen ∧
    erhaeltNurVerdienteHeuer { beispielEntlassung with untuechtigOderPflichtverletzung := .offen } = .offen ∧
    erhaeltNurVerdienteHeuer { anstellung := .aufUnbestimmteZeit, reiseUebernommen := true } = .offen ∧
    hatEntschaedigungNach548 { beispielEntlassung with reiseUebernommen := false } = .offen ∧
    hatEntschaedigungNach548 { beispielEntlassung with anstellung := .fuerBestimmteReise } = .offen ∧
    hatEntschaedigungNach548 { beispielEntlassung with reiseVerhindertDurchZufall := .offen } = .offen := by decide

/-! ## § 549: Berechnung der Heuer -/

/-- § 549 Satz 1: War die Heuer in Bausch und Bogen für die ganze Reise bedungen, so wird die verdiente Heuer mit Rücksicht auf den vollen Heuerbetrag nach dem Verhältnis der geleisteten Dienste sowie des zurückgelegten Teiles der Reise bestimmt: Das Modell nimmt das maßgebende Verhältnis (Teil zum Ganzen, höchstens 1) als Eingabe und rechnet die verdiente Heuer als Anteil des vollen Betrags; ist das Verhältnis nicht angegeben (Nenner null) oder größer als 1, ist der Betrag nicht bestimmt (`none`).
    @key p549/t1/satz1 -/
def verdienteBauschHeuer (vollerHeuerbetragCent : Nat) (verhaeltnisZaehler verhaeltnisNenner : Nat) : Option Betrag :=
  if verhaeltnisNenner = 0 ∨ verhaeltnisNenner < verhaeltnisZaehler then none
  else some ⟨vollerHeuerbetragCent * verhaeltnisZaehler, verhaeltnisNenner⟩

/-- § 549 Satz 2: Zur Ermittelung der Heuer für einzelne Monate wird die durchschnittliche Dauer der Reise in Ansatz gebracht und danach die Heuer für die einzelnen Monate berechnet: Die Monatsheuer ist der volle Heuerbetrag geteilt durch die durchschnittliche Dauer in Monaten (Eingabe, ganze Monate); bei Dauer null ist sie nicht bestimmt (`none`).
    @key p549/t1/satz2 -/
def monatsheuerAusBausch (vollerHeuerbetragCent : Nat) (durchschnittlicheDauerMonate : Nat) : Option Betrag :=
  if durchschnittlicheDauerMonate = 0 then none else some ⟨vollerHeuerbetragCent, durchschnittlicheDauerMonate⟩

/-- § 549 Satz 3: Bei Berechnung der Heuer für einzelne Tage wird der Monat zu dreißig Tagen gerechnet: Die Tagesheuer ist ein Dreißigstel der Monatsheuer.
    @key p549/t1/satz3 -/
def tagesheuer (monatsheuer : Betrag) : Betrag := ⟨monatsheuer.zaehlerCent, monatsheuer.nenner * 30⟩

/-- **Befund (§ 549 Satz 3):** Dreißig Tagesheuern sind eine Monatsheuer, nicht mehr und nicht weniger (ein Tag weniger oder mehr gibt eine andere Summe). -/
theorem tagesheuer_dreissig (m : Betrag) (hm : m.nenner ≠ 0) :
    Betrag.gleich ((tagesheuer m).mal 30) m = true ∧ Betrag.gleich ((tagesheuer m).mal 29) m = false ∧
    Betrag.gleich ((tagesheuer m).mal 31) m = false ∨ m.zaehlerCent = 0 := by
  by_cases h0 : m.zaehlerCent = 0
  · exact Or.inr h0
  · left
    have hp : 0 < m.zaehlerCent := Nat.pos_of_ne_zero h0
    have hn : 0 < m.nenner := Nat.pos_of_ne_zero hm
    have e0 : m.zaehlerCent * 30 * m.nenner = m.zaehlerCent * (m.nenner * 30) := by ac_rfl
    have e1 : m.zaehlerCent * 29 * m.nenner = 29 * (m.zaehlerCent * m.nenner) := by ac_rfl
    have e2 : m.zaehlerCent * 31 * m.nenner = 31 * (m.zaehlerCent * m.nenner) := by ac_rfl
    have e3 : m.zaehlerCent * (m.nenner * 30) = 30 * (m.zaehlerCent * m.nenner) := by ac_rfl
    have hk : 0 < m.zaehlerCent * m.nenner := Nat.mul_pos hp hn
    generalize m.zaehlerCent * m.nenner = k at *
    simp only [Betrag.gleich, tagesheuer, Betrag.mal, beq_iff_eq, beq_eq_false_iff_ne, ne_eq]
    exact ⟨e0, fun h => by omega, fun h => by omega⟩

/-- Die Heuer für `tage` Tage nach § 549 Satz 3. -/
def heuerFuerTage (monatsheuer : Betrag) (tage : Nat) : Betrag := (tagesheuer monatsheuer).mal tage

/-- Die Entschädigung nach § 548 als Spanne zweier Lesarten (Beträge als Bruch von Cent). -/
structure Spanne548 where
  /-- Lesart ‚die Heuer für die voraussichtliche Dauer, mindestens für einen Monat‘ (ein Betrag). -/
  dauerMindestensMonat : Betrag
  /-- Lesart ‚die Heuer für einen Monat und für die Dauer‘ (zwei Beträge). -/
  monatPlusDauer : Betrag
  deriving DecidableEq, Repr

/-- § 548 (Betrag): Die Entschädigung ist die Heuer für einen Monat und für die voraussichtliche Dauer der Reise nach dem Rückbeförderungshafen (Dauer in Tagen, Eingabe), die Tage nach § 549 Satz 3 mit dreißig Tagen je Monat. Der Wortlaut lässt zwei Lesarten (zwei Beträge oder ein Betrag, mindestens ein Monat): Das Modell gibt beide an (`Spanne548`) und entscheidet nicht.
    @key p548/t1 -/
def entschaedigungNach548 (monatsheuer : Betrag) (dauerDerRueckreiseTage : Nat) : Spanne548 :=
  let dauer := heuerFuerTage monatsheuer dauerDerRueckreiseTage
  { dauerMindestensMonat := Betrag.groesser monatsheuer dauer, monatPlusDauer := Betrag.plus monatsheuer dauer }

theorem bausch_beispiele :
    verdienteBauschHeuer 120000 1 4 = some ⟨120000, 4⟩ ∧ verdienteBauschHeuer 120000 1 1 = some ⟨120000, 1⟩ ∧ Betrag.gleich (Betrag.plus ⟨1, 2⟩ ⟨1, 3⟩) ⟨5, 6⟩ = true ∧ Betrag.gleich (Betrag.plus ⟨1, 2⟩ ⟨1, 3⟩) ⟨2, 5⟩ = false ∧ verdienteBauschHeuer 120000 4 4 = some ⟨480000, 4⟩ ∧
    verdienteBauschHeuer 120000 5 4 = none ∧ verdienteBauschHeuer 120000 1 0 = none ∧ verdienteBauschHeuer 120000 0 4 = some ⟨0, 4⟩ ∧
    monatsheuerAusBausch 120000 4 = some ⟨120000, 4⟩ ∧ monatsheuerAusBausch 120000 0 = none ∧
    tagesheuer ⟨30000, 1⟩ = ⟨30000, 30⟩ ∧ Betrag.gleich (heuerFuerTage ⟨30000, 1⟩ 30) ⟨30000, 1⟩ = true ∧
    Betrag.gleich (heuerFuerTage ⟨30000, 1⟩ 15) ⟨15000, 1⟩ = true ∧ Betrag.gleich (heuerFuerTage ⟨30000, 1⟩ 1) ⟨1000, 1⟩ = true ∧
    Betrag.gleich (heuerFuerTage ⟨30000, 1⟩ 1) ⟨1001, 1⟩ = false := by decide

/-- Beispiele zu § 548 (beide Lesarten): Monatsheuer 3 000,00 Euro (300 000 Cent), Dauer 20 Tage (Tagesheuer 100,00 Euro). ‚Ein Monat und die Dauer‘ gibt 5 000,00 Euro (300 000 plus 200 000 Cent); ‚die Dauer, mindestens ein Monat‘ gibt nur 3 000,00 Euro (die Dauer von 2 000,00 Euro liegt unter einem Monat). Bei 45 Tagen (4 500,00 Euro) liegt die zweite Lesart bei 4 500,00 Euro, die erste bei 7 500,00 Euro; bei 0 Tagen ist es in beiden ein Monat. Die Lesarten gehen also auseinander, sobald die Dauer größer als null ist. -/
theorem entschaedigung_548_beispiele :
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 20).monatPlusDauer ⟨500000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 20).dauerMindestensMonat ⟨300000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 45).monatPlusDauer ⟨750000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 45).dauerMindestensMonat ⟨450000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 0).monatPlusDauer ⟨300000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 0).dauerMindestensMonat ⟨300000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 1).monatPlusDauer ⟨310000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 20).monatPlusDauer ⟨499999, 1⟩ = false ∧
    Betrag.gleich (entschaedigungNach548 ⟨300000, 1⟩ 20).dauerMindestensMonat ⟨499999, 1⟩ = false ∧
    Betrag.gleich (entschaedigungNach548 ⟨100000, 3⟩ 45).dauerMindestensMonat ⟨50000, 1⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨100000, 3⟩ 45).monatPlusDauer ⟨250000, 3⟩ = true ∧
    Betrag.gleich (entschaedigungNach548 ⟨100000, 3⟩ 20).dauerMindestensMonat ⟨100000, 3⟩ = true ∧
    (entschaedigungNach548 ⟨300000, 1⟩ 30).dauerMindestensMonat = ⟨9000000, 30⟩ ∧
    Betrag.groesser ⟨1, 2⟩ ⟨2, 4⟩ = ⟨2, 4⟩ ∧ Betrag.groesser ⟨2, 4⟩ ⟨1, 2⟩ = ⟨1, 2⟩ ∧ Betrag.groesser ⟨1, 2⟩ ⟨1, 3⟩ = ⟨1, 2⟩ ∧ Betrag.groesser ⟨1, 3⟩ ⟨1, 2⟩ = ⟨1, 2⟩ ∧ Betrag.hoechstens ⟨1, 3⟩ ⟨1, 2⟩ = true ∧ Betrag.hoechstens ⟨1, 2⟩ ⟨1, 3⟩ = false := by decide

/-! ## § 547 Abs 2 und 3: Rückbeförderung, Vergütung, Schiffbruch -/

/-- Die Wahl des Schiffers nach § 547 Abs 2 Satz 1. -/
inductive Wahl where
  | freieRueckbefoerderung
  | entsprechendeVerguetung
  /-- Beide Ansprüche zugleich. -/
  | beides
  deriving DecidableEq, Repr

/-- § 547 Abs 2 Satz 1: Erfolgt in den Fällen des Abs 1 die Entlassung während der Reise, so kann der Schiffer außerdem nach seiner Wahl entweder freie Rückbeförderung nach dem Hafen, wo er geheuert worden ist, oder eine entsprechende Vergütung beanspruchen: Je einer der beiden Ansprüche (`ja`), nicht beide zugleich (`nein`); außerhalb der Fälle des Abs 1 oder bei Entlassung nicht während der Reise sagt Satz 1 nichts (`offen`).
    @key p547/abs2/satz1 -/
def anspruchNachWahl (w : Wahl) (fallDesAbs1 entlassungWaehrendDerReise : Bool) : Wertung :=
  if fallDesAbs1 && entlassungWaehrendDerReise then
    (match w with
      | .beides => .nein
      | _ => .ja)
  else .offen

/-- **Befund (§ 547 Abs 2 Satz 1):** Je ein Anspruch feststehend genau bei Fall des Abs 1 und Entlassung während der Reise; beide zugleich feststehend nicht. -/
theorem wahl_gdw (w : Wahl) (f e : Bool) :
    (anspruchNachWahl w f e = .ja ↔ w ≠ .beides ∧ f = true ∧ e = true) ∧ (anspruchNachWahl w f e = .nein ↔ w = .beides ∧ f = true ∧ e = true) := by
  cases w <;> cases f <;> cases e <;> simp [anspruchNachWahl]

/-- § 547 Abs 2 Satz 2: Im Falle des Verlustes des Schiffes durch Schiffbruch hat der Schiffer darüber hinaus Anspruch auf Entschädigung für jeden Tag der infolge des Schiffbruchs eingetretenen Arbeitslosigkeit in Höhe des Tagesbetrags seiner Heuer, höchstens bis zum Gesamtbetrage von zwei Monatsheuern: Tage mal Tagesbetrag, gedeckelt bei zwei Monatsheuern; ohne Schiffbruch nicht bestimmt (`none`).
    @key p547/abs2/satz2 -/
def schiffbruchEntschaedigung (verlustDurchSchiffbruch : Bool) (tageArbeitslosigkeit : Nat) (tagesbetragCent monatsheuerCent : Nat) : Option Nat :=
  if verlustDurchSchiffbruch then some (min (tageArbeitslosigkeit * tagesbetragCent) (2 * monatsheuerCent)) else none

/-- **Befund (§ 547 Abs 2 Satz 2):** Die Entschädigung überschreitet nie zwei Monatsheuern und nie Tage mal Tagesbetrag. -/
theorem schiffbruch_gedeckelt (t d m e : Nat) (h : schiffbruchEntschaedigung true t d m = some e) : e ≤ 2 * m ∧ e ≤ t * d := by
  simp only [schiffbruchEntschaedigung, ite_true, Option.some.injEq] at h
  subst h
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- **Befund (§ 547 Abs 2 Satz 2):** Mit dem Tagesbetrag als Dreißigstel der Monatsheuer (§ 549 Satz 3, hier als Eingabe `30 * Tagesbetrag = Monatsheuer`) ist die Deckelung bei 60 Tagen erreicht: bei 59 Tagen noch darunter, bei 60 und mehr Tagen genau zwei Monatsheuern. -/
theorem schiffbruch_grenzen (d m : Nat) (hd : 30 * d = m) (hp : 0 < d) :
    schiffbruchEntschaedigung true 59 d m = some (59 * d) ∧ schiffbruchEntschaedigung true 60 d m = some (2 * m) ∧
    schiffbruchEntschaedigung true 61 d m = some (2 * m) ∧ schiffbruchEntschaedigung false 61 d m = none := by
  subst hd
  refine ⟨?_, ?_, ?_, rfl⟩ <;> simp only [schiffbruchEntschaedigung, ite_true] <;> congr 1 <;> omega

/-- Ein Bestandteil des Anspruchs auf freie Rückbeförderung (§ 547 Abs 3). -/
inductive Bestandteil where
  | beförderungDesSchiffers
  | unterhaltWaehrendDerReise
  | befoerderungDerSachen
  /-- Jeder andere Bestandteil: § 547 Abs 3 sagt nichts. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 547 Abs 3: Ein nach den Vorschriften dieses Gesetzbuchs begründeter Anspruch auf freie Rückbeförderung umfasst auch den Unterhalt während der Reise sowie die Beförderung der Sachen des Schiffers (`ja`); für andere Bestandteile und ohne Anspruch auf freie Rückbeförderung sagt Abs 3 nichts (`offen`).
    @key p547/abs3 -/
def rueckbefoerderungUmfasst (b : Bestandteil) (anspruchAufFreieRueckbefoerderung : Bool) : Wertung :=
  if anspruchAufFreieRueckbefoerderung then
    (match b with
      | .unterhaltWaehrendDerReise | .befoerderungDerSachen => .ja
      | .beförderungDesSchiffers | .anderer => .offen)
  else .offen

/-- Beispiele zu § 547: Wahl, Umfang der Rückbeförderung, Schiffbruch an den Grenzen. -/
theorem rueckbefoerderung_beispiele :
    anspruchNachWahl .freieRueckbefoerderung true true = .ja ∧ anspruchNachWahl .entsprechendeVerguetung true true = .ja ∧
    anspruchNachWahl .beides true true = .nein ∧ anspruchNachWahl .freieRueckbefoerderung true false = .offen ∧
    anspruchNachWahl .freieRueckbefoerderung false true = .offen ∧
    rueckbefoerderungUmfasst .unterhaltWaehrendDerReise true = .ja ∧ rueckbefoerderungUmfasst .befoerderungDerSachen true = .ja ∧
    rueckbefoerderungUmfasst .anderer true = .offen ∧ rueckbefoerderungUmfasst .unterhaltWaehrendDerReise false = .offen ∧
    schiffbruchEntschaedigung true 10 1000 30000 = some 10000 ∧ schiffbruchEntschaedigung true 60 1000 30000 = some 60000 ∧
    schiffbruchEntschaedigung true 61 1000 30000 = some 60000 ∧ schiffbruchEntschaedigung true 59 1000 30000 = some 59000 ∧
    schiffbruchEntschaedigung false 10 1000 30000 = none ∧
    arbeitsvertragRechteBeruehrt true = .nein ∧ arbeitsvertragRechteBeruehrt false = .offen ∧
    enthebbar true true = .ja ∧ enthebbar false true = .offen := by decide

/-! ## § 550: Rückreise endet nicht im Heimatshafen -/

/-- Die Anstellung nach § 550. -/
inductive Anstellung550 where
  | fuerAusreiseUndRueckreise
  | aufUnbestimmteZeit
  /-- Jede andere Anstellung: § 550 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Ansprüche nach § 550. -/
inductive Anspruch550 where
  | freieRueckbefoerderung
  | fortbezugDerHeuerWaehrendDerReise
  | entsprechendeVerguetung
  deriving DecidableEq, Repr

/-- § 550: Endet die Rückreise des Schiffes nicht in dem Heimatshafen und war der Schiffer für die Ausreise und die Rückreise oder auf unbestimmte Zeit angestellt, so hat er Anspruch auf freie Rückbeförderung nach dem Hafen, wo er geheuert worden ist, und auf Fortbezug der Heuer während der Reise oder nach seiner Wahl auf eine entsprechende Vergütung: Die Ansprüche (freie Rückbeförderung, Fortbezug der Heuer, nach Wahl entsprechende Vergütung) haben nach dem Text alle dieselben Voraussetzungen, deshalb gibt die Funktion für sie ein gemeinsames Ergebnis (`ja` unter diesen Voraussetzungen); welche Ansprüche zugleich gewählt werden können, regelt `zugleichBeanspruchbar`. Sonst sagt § 550 nichts (`offen`).
    @key p550/t1 -/
def anspruchNach550 (rueckreiseEndetNichtImHeimatshafen : Bool) (a : Anstellung550) : Wertung :=
  if rueckreiseEndetNichtImHeimatshafen then
    (match a with
      | .fuerAusreiseUndRueckreise | .aufUnbestimmteZeit => .ja
      | .andere => .offen)
  else .offen

/-- § 550 (Wahl): Der Fortbezug der Heuer und die entsprechende Vergütung stehen nach dem Wortlaut (‚oder nach seiner Wahl‘) nebeneinander, nicht zusammen (`nein`); ob die Vergütung auch die Rückbeförderung ersetzt, sagt der Text nicht (`offen`); jeder Anspruch zusammen mit sich selbst `ja`; die übrigen Paare `ja`.
    @key p550/t1 -/
def zugleichBeanspruchbar (a b : Anspruch550) : Wertung :=
  match a, b with
  | .entsprechendeVerguetung, .fortbezugDerHeuerWaehrendDerReise => .nein
  | .fortbezugDerHeuerWaehrendDerReise, .entsprechendeVerguetung => .nein
  | .entsprechendeVerguetung, .freieRueckbefoerderung => .offen
  | .freieRueckbefoerderung, .entsprechendeVerguetung => .offen
  | _, _ => .ja

/-- **Befund (§ 550):** Die Ansprüche bestehen genau bei Rückreise ohne Heimatshafen und den beiden Anstellungsarten; sonst offen, nie ‚nein‘. -/
theorem anspruch_550_gdw (r : Bool) (a : Anstellung550) :
    (anspruchNach550 r a = .ja ↔ r = true ∧ a ≠ .andere) ∧ anspruchNach550 r a ≠ .nein := by
  cases r <;> cases a <;> simp [anspruchNach550]

theorem anspruch_550_beispiele :
    anspruchNach550 true .fuerAusreiseUndRueckreise = .ja ∧ anspruchNach550 true .aufUnbestimmteZeit = .ja ∧
    anspruchNach550 true .andere = .offen ∧ anspruchNach550 false .aufUnbestimmteZeit = .offen ∧
    zugleichBeanspruchbar .entsprechendeVerguetung .fortbezugDerHeuerWaehrendDerReise = .nein ∧
    zugleichBeanspruchbar .fortbezugDerHeuerWaehrendDerReise .entsprechendeVerguetung = .nein ∧
    zugleichBeanspruchbar .freieRueckbefoerderung .entsprechendeVerguetung = .offen ∧
    zugleichBeanspruchbar .entsprechendeVerguetung .freieRueckbefoerderung = .offen ∧
    zugleichBeanspruchbar .freieRueckbefoerderung .fortbezugDerHeuerWaehrendDerReise = .ja ∧
    zugleichBeanspruchbar .entsprechendeVerguetung .entsprechendeVerguetung = .ja := by decide

/-! ## § 551: Verbleiben im Dienst, Kündigung nach zwei oder drei Jahren -/

/-- § 551 Abs 1: Der auf unbestimmte Zeit angestellte Schiffer muss, sobald er eine Reise angetreten hat, im Dienste verbleiben, bis das Schiff in den Heimatshafen oder in einen inländischen Hafen zurückgekehrt und die Entlöschung erfolgt ist: Bis dahin besteht die Pflicht (`ja`); nach der Rückkehr mit Entlöschung sagt Abs 1 nichts mehr (`offen`: ‚bis‘ begrenzt die Pflicht, ordnet aber keine Freiheit an); bei anderer Anstellung oder ohne Antritt der Reise sagt Abs 1 nichts (`offen`).
    @key p551/abs1 -/
def mussImDienstVerbleiben (aufUnbestimmteZeitAngestellt reiseAngetreten zurueckgekehrtInHeimatOderInlandshafen entloeschungErfolgt : Bool) : Wertung :=
  if aufUnbestimmteZeitAngestellt && reiseAngetreten && !(zurueckgekehrtInHeimatOderInlandshafen && entloeschungErfolgt) then .ja else .offen

/-- **Befund (§ 551 Abs 1):** Die Pflicht besteht feststehend genau dann, wenn der auf unbestimmte Zeit Angestellte die Reise angetreten hat und das Schiff noch nicht zurückgekehrt und entlöscht ist; sonst offen, nie ‚nein‘. -/
theorem bleibt_im_dienst_gdw (u a z e : Bool) :
    (mussImDienstVerbleiben u a z e = .ja ↔ u = true ∧ a = true ∧ (z = false ∨ e = false)) ∧ mussImDienstVerbleiben u a z e ≠ .nein := by
  cases u <;> cases a <;> cases z <;> cases e <;> simp [mussImDienstVerbleiben]

/-- § 551 Abs 2 Satz 1 (Zeit): Sind seit der ersten Abreise zwei oder drei Jahre verflossen, je nachdem sich das Schiff zur Zeit der Kündigung in einem europäischen oder außereuropäischen Hafen befindet? Mit der Dauer nach dem Hafen (zwei oder drei Jahre; bei offener Einordnung des Hafens müssen beide Lesarten übereinstimmen) rechnet das Modell vom Tag der ersten Abreise den Jahrestag; `nein` bis zum rechnerischen Ende, `ja` nach dem spätesten Ende (Art 5 EuFrÜb), dazwischen `offen`. Das ist nur die Frage nach der Zeit, nicht das Recht auf Entlassung (`entlassungFordernKann`).
    @key p551/abs2/satz1 -/
def zweiOderDreiJahreVerflossen (ersteAbreise tagDerKuendigung : Datum) (europaeischerHafenZurZeitDerKuendigung : Wertung) (r : Regel := Regel.zivilrecht) : Wertung :=
  let zwei := rechtNachAblauf (Datum.plusJahre ersteAbreise 2) tagDerKuendigung r
  let drei := rechtNachAblauf (Datum.plusJahre ersteAbreise 3) tagDerKuendigung r
  match europaeischerHafenZurZeitDerKuendigung with
  | .ja => zwei
  | .nein => drei
  | .offen => lesartenGleich zwei drei

/-- § 551 Abs 2 Satz 1: Der nach Abs 1 auf unbestimmte Zeit angestellte Schiffer, der eine Reise angetreten hat, kann seine Entlassung fordern, wenn seit der ersten Abreise zwei oder drei Jahre verflossen sind: Sind die Voraussetzungen (Anstellung auf unbestimmte Zeit, Reiseantritt) erfüllt und ist die Zeit feststehend verflossen (`zweiOderDreiJahreVerflossen`), besteht das Recht (`ja`); sonst sagt Satz 1 nichts (`offen`, nie `nein`): Der Wortlaut nennt mit ‚wenn … verflossen sind‘ eine hinreichende, nicht die einzige Bedingung; ob der Schiffer vorher entlassen werden kann, sagt Satz 1 nicht.
    @key p551/abs2/satz1 -/
def entlassungFordernKann (aufUnbestimmteZeitAngestellt reiseAngetreten : Bool) (ersteAbreise tagDerKuendigung : Datum)
    (europaeischerHafenZurZeitDerKuendigung : Wertung) (r : Regel := Regel.zivilrecht) : Wertung :=
  if aufUnbestimmteZeitAngestellt && reiseAngetreten then
    nurJa (zweiOderDreiJahreVerflossen ersteAbreise tagDerKuendigung europaeischerHafenZurZeitDerKuendigung r)
  else .offen

/-- Die Dauer nach dem Hafen: ein Hafen am Mittelländischen, Schwarzen oder Asowschen Meer ist europäisch (§ 483), sonst nach der gewöhnlichen Einordnung (Wertung). Die Wertung für `entlassungFordernKann` kommt daraus. -/
def hafenEuropaeisch (meer : Meer) (gewoehnlichEuropaeisch : Wertung := .offen) : Wertung := europaeischerHafen meer gewoehnlichEuropaeisch

/-- Beispiele zur Zeit (`zweiOderDreiJahreVerflossen`; Zwei- und Dreijahresfrist, beidseitig): Erste Abreise am Donnerstag, 13. 3. 2025; zwei Jahre enden am Samstag, 13. 3. 2027, nach Art 5 EuFrÜb am Montag, 15. 3. (Entlassung erst ab Dienstag, 16. 3., sicher); am Samstag selbst noch nicht, am Sonntag und Montag `offen`. Bei außereuropäischem Hafen (drei Jahre) endet die Zeit am Montag, 13. 3. 2028 (keine Verschiebung): bis dahin `nein`, ab 14. 3. `ja`. Bei offenem Hafen gehen die Lesarten (zwei oder drei Jahre) bis 13. 3. 2028 auseinander (`offen`); erst danach `ja`. Erste Abreise am Freitag, 26. 3. 2025: Das Ende nach zwei Jahren ist der Karfreitag, 26. 3. 2027 (Karfreitag offen): bis dahin `nein`, vom 27. bis 30. 3. `offen`, ab 31. 3. `ja`. Ein Datum vor der Zeit ist nie `ja`. -/
theorem entlassung_fordern_beispiele :
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 12⟩ .ja = .nein ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 13⟩ .ja = .nein ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 14⟩ .ja = .offen ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 15⟩ .ja = .offen ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .ja = .ja ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2028, 3, 13⟩ .nein = .nein ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2028, 3, 14⟩ .nein = .ja ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2028, 3, 15⟩ .nein = .ja ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 12⟩ .offen = .nein ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .offen = .offen ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2028, 3, 15⟩ .offen = .ja ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 26⟩ ⟨2027, 3, 26⟩ .ja = .nein ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 26⟩ ⟨2027, 3, 27⟩ .ja = .offen ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 26⟩ ⟨2027, 3, 30⟩ .ja = .offen ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 26⟩ ⟨2027, 3, 31⟩ .ja = .ja ∧
    zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 14⟩ .ja Regel.abgb903 = .ja ∧ zweiOderDreiJahreVerflossen ⟨2025, 3, 13⟩ ⟨2027, 3, 13⟩ .ja Regel.abgb903 = .nein ∧
    hafenEuropaeisch .schwarz = .ja ∧ hafenEuropaeisch .anderes = .offen ∧ hafenEuropaeisch .anderes .nein = .nein := by decide +kernel

/-- **Befund (§ 551 Abs 2 Satz 1):** Das Recht, die Entlassung zu fordern, ist nie `nein` (der Text sagt nur, wann es besteht, nicht, wann nicht), und es besteht feststehend nur beim auf unbestimmte Zeit angestellten Schiffer, der eine Reise angetreten hat, und wenn die Zeit feststehend verflossen ist. -/
theorem entlassung_fordern_nie_nein (u a : Bool) (e t : Datum) (h : Wertung) (r : Regel) :
    entlassungFordernKann u a e t h r ≠ .nein ∧
    (entlassungFordernKann u a e t h r = .ja ↔ u = true ∧ a = true ∧ zweiOderDreiJahreVerflossen e t h r = .ja) := by
  unfold entlassungFordernKann nurJa
  cases u <;> cases a <;> simp <;> split <;> simp_all

/-- Beispiele zum Recht nach § 551 Abs 2 Satz 1 (erste Abreise 13. 3. 2025, europäischer Hafen): Vor Ablauf der zwei Jahre (12. 3. 2027) sagt Satz 1 nichts (`offen`, nicht `nein`), ebenso am rechnerischen Ende und in der Zeit bis zum spätesten Ende (14. und 15. 3. 2027); am 16. 3. 2027 besteht das Recht (`ja`). Ohne Anstellung auf unbestimmte Zeit oder ohne Reiseantritt sagt Satz 1 auch nach Ablauf nichts (`offen`). -/
theorem entlassung_fordern_voraussetzungen :
    entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2027, 3, 12⟩ .ja = .offen ∧ entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2027, 3, 13⟩ .ja = .offen ∧
    entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2027, 3, 14⟩ .ja = .offen ∧ entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .ja = .ja ∧
    entlassungFordernKann false true ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .ja = .offen ∧ entlassungFordernKann true false ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .ja = .offen ∧
    entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2028, 3, 13⟩ .nein = .offen ∧ entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2028, 3, 14⟩ .nein = .ja ∧
    entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2027, 3, 16⟩ .offen = .offen ∧ entlassungFordernKann true true ⟨2025, 3, 13⟩ ⟨2028, 3, 15⟩ .offen = .ja := by decide +kernel

/-- § 551 Abs 2 Satz 2: Der Schiffer hat in einem solchen Falle (Entlassung nach Satz 1 gefordert) dem Reeder die zu seiner Ersetzung erforderliche Zeit zu gewähren und den Dienst inzwischen fortzusetzen, jedenfalls die laufende Reise zu beendigen: Wird die Entlassung nach Satz 1 nicht gefordert, sagt Satz 2 nichts (`offen`). Sonst besteht die Pflicht, solange die laufende Reise nicht beendet ist (`ja`); ist sie beendet, besteht sie, solange die erforderliche Zeit nicht verstrichen ist (`ja`); ist sie verstrichen oder offen, sagt der Text nichts (`offen`, nicht `nein`: ‚inzwischen‘ begrenzt die Pflicht, ordnet aber keine Freiheit an, wie das ‚bis‘ in Abs 1).
    @key p551/abs2/satz2 -/
def dienstFortsetzenPflicht (entlassungNachSatz1Gefordert laufendeReiseBeendet : Bool) (erforderlicheZeitZurErsetzungVerstrichen : Wertung) : Wertung :=
  if entlassungNachSatz1Gefordert then
    (if laufendeReiseBeendet then
      (match erforderlicheZeitZurErsetzungVerstrichen with
        | .nein => .ja
        | _ => .offen)
    else .ja)
  else .offen

/-- § 551 Abs 3: Ordnet der Reeder sofort nach der Kündigung die Rückreise an, so ist der Schiffer verpflichtet, das Schiff zurückzuführen (`ja`); wurde die Rückreise nicht sofort angeordnet oder gar nicht, sagt Abs 3 nichts (`offen`).
    @key p551/abs3 -/
def zurueckfuehrenPflicht (rueckreiseAngeordnet : Bool) (sofortNachDerKuendigung : Wertung := .offen) : Wertung :=
  if rueckreiseAngeordnet then nurJa sofortNachDerKuendigung else .offen

theorem dienst_beispiele :
    mussImDienstVerbleiben true true false false = .ja ∧ mussImDienstVerbleiben true true true false = .ja ∧ mussImDienstVerbleiben true true false true = .ja ∧
    mussImDienstVerbleiben true true true true = .offen ∧ mussImDienstVerbleiben true false false false = .offen ∧
    mussImDienstVerbleiben false true false false = .offen ∧
    dienstFortsetzenPflicht true false .ja = .ja ∧ dienstFortsetzenPflicht true false .nein = .ja ∧ dienstFortsetzenPflicht true true .nein = .ja ∧
    dienstFortsetzenPflicht true true .ja = .offen ∧ dienstFortsetzenPflicht true true .offen = .offen ∧
    dienstFortsetzenPflicht false false .nein = .offen ∧ dienstFortsetzenPflicht false true .nein = .offen ∧ dienstFortsetzenPflicht false false .ja = .offen ∧
    zurueckfuehrenPflicht true .ja = .ja ∧ zurueckfuehrenPflicht true .nein = .offen ∧ zurueckfuehrenPflicht true = .offen ∧
    zurueckfuehrenPflicht false .ja = .offen := by decide

/-! ## § 552: Schiffspart des Schiffers -/

/-- § 552 Satz 1: Die Schiffspart, mit der der Schiffer auf Grund einer mit den übrigen Reedern getroffenen Vereinbarung als Mitreeder beteiligt ist, ist im Falle seiner unfreiwilligen Entlassung auf sein Verlangen von den Mitreedern gegen Auszahlung des durch Sachverständige zu bestimmenden Schätzungswerts zu übernehmen: Bei Mitreederschaft auf Grund der Vereinbarung, feststehend unfreiwilliger Entlassung und Verlangen besteht die Pflicht der Mitreeder (`ja`); sonst `offen`.
    @key p552/t1/satz1 -/
def mitreederMussUebernehmen (mitreederAufGrundVereinbarung : Bool) (unfreiwilligEntlassen : Wertung) (verlangtUebernahme : Bool) : Wertung :=
  if mitreederAufGrundVereinbarung && verlangtUebernahme then nurJa unfreiwilligEntlassen else .offen

/-- **Befund (§ 552 Satz 1):** Übernahmepflicht feststehend genau dann, wenn Mitreederschaft auf Grund der Vereinbarung besteht, die Entlassung unfreiwillig ist und der Schiffer verlangt; sonst offen, nie ‚nein‘. -/
theorem schiffspart_gdw (m : Bool) (u : Wertung) (v : Bool) :
    (mitreederMussUebernehmen m u v = .ja ↔ m = true ∧ u = .ja ∧ v = true) ∧ mitreederMussUebernehmen m u v ≠ .nein := by
  cases m <;> cases u <;> cases v <;> simp [mitreederMussUebernehmen, nurJa]

/-- § 552 Satz 2: Dieses Recht des Schiffers erlischt, wenn er die Erklärung, davon Gebrauch zu machen, ohne Grund verzögert: Ist die Erklärung verzögert und ohne Grund verzögert, erlischt das Recht (`ja`); sonst sagt Satz 2 nichts (`offen`).
    @key p552/t1/satz2 -/
def rechtErloschen (erklaerungVerzoegert verzoegerungOhneGrund : Wertung) : Wertung := nurJa (Wertung.und erklaerungVerzoegert verzoegerungOhneGrund)

/-- **Befund (§ 552 Satz 2):** Erloschen feststehend genau dann, wenn die Verzögerung feststeht und ohne Grund erfolgt; sonst offen, nie ‚nein‘. -/
theorem erloschen_gdw (v g : Wertung) : (rechtErloschen v g = .ja ↔ v = .ja ∧ g = .ja) ∧ rechtErloschen v g ≠ .nein := by
  cases v <;> cases g <;> simp [rechtErloschen, nurJa, Wertung.und]

theorem schiffspart_beispiele :
    mitreederMussUebernehmen true .ja true = .ja ∧ mitreederMussUebernehmen true .nein true = .offen ∧ mitreederMussUebernehmen true .offen true = .offen ∧
    mitreederMussUebernehmen true .ja false = .offen ∧ mitreederMussUebernehmen false .ja true = .offen ∧
    rechtErloschen .ja .ja = .ja ∧ rechtErloschen .ja .nein = .offen ∧ rechtErloschen .nein .ja = .offen ∧ rechtErloschen .offen .ja = .offen := by decide

/-- Voreinstellungen (offen) als Gegenprobe zur Mutationsprüfung. -/
theorem voreinstellungen_offen :
    zurueckfuehrenPflicht true = .offen ∧ erhaeltNurVerdienteHeuer { anstellung := .aufUnbestimmteZeit, reiseUebernommen := true } = .offen := by decide

end AustrianLawLean.UGB.SchifferEntlassungHeuer
