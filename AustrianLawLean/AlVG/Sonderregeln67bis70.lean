import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Erstattung an Sozialhilfeträger, Verpfändung, Auskunftspflichten, Gebührenfreiheit (§§ 67 bis 70 AlVG)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 6 § 67 (`NOR12109077`), Art. 6 § 68 (`NOR40069447`), Art. 6 § 69 (`NOR40210718`), Art. 6 § 70 (`NOR40280225`).

Seit 1. Jänner 2027 (BGBl. I Nr. 62/2026, § 79 Abs 193) gibt es § 70 Abs 3: „Die Befreiung von Gebühren,
Verwaltungsabgaben und Barauslagen gilt auch im Beschwerdeverfahren vor dem Bundesverwaltungsgericht.“ Abs 1 und 2 sind
gleich.

Zitate:
* **Art. 6 § 67 AlVG:**
  * Art 6 § 67 Satz 1: „Hat ein Sozialhilfeträger einen Arbeitslosen für einen Zeitraum unterstützt und wird dem Arbeitslosen das Arbeitslosengeld (die Notstandshilfe) später für diese Zeit bewilligt, so hat die regionale Geschäftsstelle dem Sozialhilfeträger die Sozialhilfeleistung zu erstatten, jedoch nicht über den Betrag des Arbeitslosengeldes (der Notstandshilfe) hinaus.“
  * Art 6 § 67 Satz 2: „Die regionale Geschäftsstelle kann dafür dem Arbeitslosen die Beträge, zu deren Erstattung sie verpflichtet ist, auf das Arbeitslosengeld (die Notstandshilfe) anrechnen.“
  * Art 6 § 67 Satz 3: „Die regionale Geschäftsstelle kann die Erstattung dem Sozialhilfeträger insoweit verweigern, als sie das Arbeitslosengeld (die Notstandshilfe) bereits ausgezahlt hat, ohne die Vorleistung des Sozialhilfeträgers gekannt zu haben.“
* **Art. 6 § 68 AlVG:**
  * Art 6 § 68 Abs 1: „Die pfändbaren Ansprüche auf Leistungen nach diesem Bundesgesetz können nur zur Deckung gesetzlicher Unterhaltsansprüche gegen den Anspruchsberechtigten mit der Maßgabe, daß § 291b der Exekutionsordnung, RGBl. Nr. 79/1896, sinngemäß anzuwenden ist, rechtswirksam verpfändet werden.“
  * Art 6 § 68 Abs 2: „Die Exekutionsordnung regelt, inwieweit Ansprüche auf Leistungen nach diesem Bundesgesetz pfändbar sind.“
* **Art. 6 § 69 AlVG:**
  * Art 6 § 69 Abs 1 Satz 1: „Alle Behörden und Ämter, die Träger der Sozialversicherung, die Urlaubskasse der Arbeiter in der Bauwirtschaft, die gesetzlichen Interessenvertretungen sowie die Berufsvereinigungen der Dienstgeber und der Dienstnehmer sind verpflichtet, die Landesgeschäftsstellen und die regionalen Geschäftsstellen in der Erfüllung ihrer Aufgaben zu unterstützen.“
  * Art 6 § 69 Abs 1 Satz 2: „Die Träger der Sozialversicherung und der Dachverband sind verpflichtet, auf automationsunterstütztem Weg gespeicherte Daten (§ 31 Abs. 4 Z 3 lit. b ASVG) über die Versicherungszeiten der Arbeitnehmer und die Beträge, mit denen sie versichert waren, an die regionalen Geschäftsstellen, Landesgeschäftsstellen sowie an das Bundesministerium für Arbeit, Soziales, Gesundheit und Konsumentenschutz zu übermitteln, die für diese Stellen eine wesentliche Voraussetzung zur Durchführung ihrer Aufgaben nach diesem Bundesgesetz bilden.“
  * Art 6 § 69 Abs 1 Satz 3: „§ 321 des Allgemeinen Sozialversicherungsgesetzes gilt auch zwischen den regionalen Geschäftsstellen bzw. Landesgeschäftsstellen und den Versicherungsträgern (dem Dachverband).“
  * Art 6 § 69 Abs 2: „Die Betriebsinhaber sind verpflichtet, den Landesgeschäftsstellen und den regionalen Geschäftsstellen alle zur Durchführung dieses Bundesgesetzes erforderlichen Auskünfte zu erteilen.“
  * Art 6 § 69 Abs 3: „Die Finanzämter haben den regionalen Geschäftsstellen die Daten, die für diese zur Wahrnehmung der ihnen durch dieses Gesetz übertragenen Aufgaben eine wesentliche Voraussetzung bilden, im Wege automationsunterstützter Datenübermittlung mitzuteilen.“
  * Art 6 § 69 Abs 4 Satz 1: „Die Bundesministerin oder der Bundesminister für Inneres hat den regionalen Geschäftsstellen die Meldedaten, die für diese zur Wahrnehmung der ihnen gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung bilden, im Wege automationsunterstützter Datenübermittlung aus dem Zentralen Melderegister (ZMR) gemäß § 16 des Meldegesetzes 1991 (MeldeG), BGBl. Nr. 9/1992, unentgeltlich in der Weise zur Verfügung zu stellen, dass diese den Gesamtdatensatz bestimmter Menschen im Datenfernverkehr aus dem Zentralen Melderegister (ZMR) ermitteln und Verknüpfungsanfragen (§ 16a Abs. 3 MeldeG) mit dem Kriterium Adresse durchführen können.“
  * Art 6 § 69 Abs 4 Satz 2: „Das Arbeitsmarktservice hat bei der Verwendung dieser Daten insbesondere die Datensicherheitsmaßnahmen gemäß § 14 Abs. 2 DSG zu treffen.“
  * Art 6 § 69 Abs 5: „Die gemäß Abs. 1 bis 4 gegenüber den regionalen Geschäftsstellen bestehenden Verpflichtungen bestehen auch gegenüber dem Bundesverwaltungsgericht, soweit die entsprechenden Daten eine wesentliche Voraussetzung zur Erfüllung seiner Aufgaben bilden.“
* **Art. 6 § 70 AlVG:**
  * Art 6 § 70 Abs 1 Satz 1: „Die im Verfahren nach diesem Bundesgesetz erforderlichen Eingaben und deren Beilagen, Ausfertigungen, Niederschriften, Entscheidungen, Vollmachten und Zeugnisse sind von den Stempel- und Rechtsgebühren befreit.“
  * Art 6 § 70 Abs 1 Satz 2: „(BGBl. Nr. 261/1967, Art. I Z. 13)“
  * Art 6 § 70 Abs 2: „Die §§ 76, 77 und 78 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 – AVG, BGBl. Nr. 51/1991, und die auf Grund dieser Bestimmungen erlassenen Verordnungen sind im Verfahren nach diesem Bundesgesetz nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §67“, „AlVG §69“ und „AlVG §70“, jeweils mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: unter
dieser Norm ist im RIS (Justiz) nichts verzeichnet). „AlVG §68“: 2 Treffer, beide gelesen:
* OGH RS0003799 (ECLI:AT:OGH0002:1992:RS0003799, 1Ob614/92; 2025-08-12): »Auch das Karenzurlaubsgeld ist ungeachtet seiner Unpfändbarkeit der Unterhaltsbemessung zugrunde zu legendes Einkommen des Unterhaltspflichtigen.« Der Rechtssatz betrifft die Unterhaltsbemessung, nicht die Verpfändung nach Abs 1; nicht übernommen.
* OGH RS0050770 (ECLI:AT:OGH0002:1928:RS0050770, 1Ob370/28): zum ALVG 1927 und nach der Norm „ALVG 1958 §68“ verzeichnet; nicht einschlägig, nicht übernommen.
VwGH, Abfrage „AlVG 1977 §67“ (0 Treffer), „§68“ (1 Treffer), „§69“ (1 Treffer), „§70“ (6 Treffer), alle gelesen:
* VwGH 96/08/0387 (ECLI:AT:VWGH:1998:1996080387.X01): »Der aufrechnungsweise Abzug gemäß § 25 Abs 4 AlVG geht gemäß § 25 Abs 4 AlVG jeder Pfändung vor und bezieht sich auf die Hälfte des Leistungsbezuges.« Das Modell kennt § 25 nicht; die Pfändbarkeit ist Eingabe (`verpfaendungWirksam`).
* VwGH 2008/08/0200 (ECLI:AT:VWGH:2010:2008080200.X02): Zu § 69 Abs 2: unrichtige Auskünfte eines Betriebsinhabers können »nur insoweit kausal für den Überbezug von Arbeitslosengeld sein, als dieser Überbezug nach jenem Zeitpunkt eintritt, zu dem die Auskunft wahrheitsgemäß hätte erteilt werden müssen.« (Folge für die Rückforderung nach § 25, nicht Gegenstand dieses Moduls).
* VwGH 2006/16/0044 (ECLI:AT:VWGH:2006:2006160044.X01): § 70 Abs 1 betreffe »die im Verwaltungsverfahren nach dem AlVG (arg.: Verfahren nach diesem Bundesgesetz) erforderlichen Eingaben und deren Beilagen, Ausfertigungen, Niederschriften, Entscheidungen, Vollmachten und Zeugnisse von den Stempel- und Rechtsgebühren, nicht aber Beschwerden an die Höchstgerichte befreit, über die im verwaltungsgerichtlichen Verfahren nach dem VwGG oder im verfassungsgerichtlichen Verfahren nach dem VfGG zu entscheiden ist.« Das Modell bildet das ab (`gebuehrenbefreit`, Schriftstückart `beschwerdeHoechstgericht`).
* VwGH 2006/16/0044 (ECLI:AT:VWGH:2006:2006160044.X06): Das AlVG weise keine planwidrige Lücke auf, die durch Analogie zu schließen wäre, wenn für Verfahren über die Notstandshilfe anders als bei bestimmten Verfahren nach dem ASVG keine Befreiung von der Gebühr nach § 24 Abs 3 VwGG normiert ist (nicht übernommen, betrifft die Gebühr nach dem VwGG).
* VwGH 96/08/0093 (ECLI:AT:VWGH:2000:1996080093.X01): Zum Verhältnis von § 70 Abs 2 AlVG zu Art II Abs 2 Z 41 EGVG und § 76 AVG (Nichtanwendung der §§ 76 bis 78 AVG gegenüber der späteren Änderung des EGVG); der Rechtssatz lässt die Frage in der Schwebe (»gedankliche Schwierigkeiten«); die Spannung ist unten vermerkt.
* Gelesen und nicht übernommen: VwGH 2006/16/0044 (ECLI:AT:VWGH:2006:2006160044.X02) und 97/16/0206 (ECLI:AT:VWGH:1997:1997160206.X01, ECLI:AT:VWGH:1997:1997160206.X03) betreffen Gebührenfragen im Verfahren vor den Höchstgerichten nach dem ASVG (§ 110 ASVG).
Der VfGH wurde nicht abgefragt.

## Spannungen

### Anwendung der §§ 76 bis 78 AVG im Verfahren nach dem AlVG
**Art:** Gerichte

**Wortlaut:** § 70 Abs 2 AlVG: „Die §§ 76, 77 und 78 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 – AVG, BGBl. Nr. 51/1991, und die auf Grund dieser Bestimmungen erlassenen Verordnungen sind im Verfahren nach diesem Bundesgesetz nicht anzuwenden.“ (NOR40280225)

**Rechtsprechung:** VwGH 96/08/0093, 15. 11. 2000 (ECLI:AT:VWGH:2000:1996080093.X01): § 70 Abs 2 sei mit der EGVG-Novelle 1959 in das AlVG gekommen; mit dem AMS-BegleitG 1994 sei Art II Abs 2 Z 41 EGVG geändert worden, so dass das AVG insgesamt auf das behördliche Verfahren der Geschäftsstellen anzuwenden sei. Es bereite »gedankliche Schwierigkeiten«, die Bezugnahme auf „Verwaltungsvorschriften“ in § 76 Abs 1 AVG auf eine Vorschrift zu beziehen, deren Regelungsinhalt sich darin erschöpft, § 76 AVG insgesamt für unanwendbar zu erklären.

**Modell:** Das Modell folgt dem Wortlaut des geltenden § 70 Abs 2 AlVG (`avgKostenAnwendbar`); der Rechtssatz entscheidet die Frage nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Kann-Bestimmungen in § 67 Satz 2 und 3:** „Kann anrechnen“ und „kann verweigern“ stellen die Maßnahme ins Ermessen der regionalen Geschäftsstelle; das Modell führt die Rechenregeln und nimmt die Ausübung des Ermessens als Eingabe (`zahlungAnArbeitslosen`, `verweigerbarBis`), es entscheidet nicht darüber.
* **„Insoweit“ in § 67 Satz 3:** Das Modell liest es als Obergrenze des verweigerbaren Betrags: der Teil der Erstattung, der durch die bereits ohne Kenntnis der Vorleistung erfolgte Auszahlung gedeckt ist.
* **Pfändbarkeit nach der Exekutionsordnung:** Wie weit die Ansprüche pfändbar sind, regelt nach Abs 2 die EO; das Modell nimmt sie als Wertung der Eingabe (`verpfaendungWirksam`), ohne § 291b EO nachzubilden.
* **Pflichten gegenüber dem Bundesverwaltungsgericht (Abs 5):** „Soweit die entsprechenden Daten eine wesentliche Voraussetzung zur Erfüllung seiner Aufgaben bilden“ ist eine Wertung (`pflichtGegenueberGericht`).

## Befunde

* **Erstattung (`erstattung_beispiele`, `erstattung_nie_ueber_alg`):** Erstattet wird die Sozialhilfeleistung, höchstens der Betrag des Arbeitslosengeldes; angerechnet auf das Arbeitslosengeld verringert sie die Zahlung an den Arbeitslosen um den Erstattungsbetrag; verweigert werden darf die Erstattung nur insoweit, als ohne Kenntnis der Vorleistung ausgezahlt wurde.
* **Verpfändung (`verpfaendung_beispiele`):** Nur zur Deckung gesetzlicher Unterhaltsansprüche und nur, soweit pfändbar.
* **Pflichten (`pflichten_tabelle`, `gericht_beispiele`):** Wer gegenüber den Geschäftsstellen wozu verpflichtet ist; gegenüber dem Bundesverwaltungsgericht dieselben Pflichten, soweit wesentlich.
* **Gebühren (`gebuehren_beispiele`, `bvwg_ab_2027`, `avg_kosten_nicht_anwendbar`):** Erforderliche Eingaben und die anderen genannten Schriftstücke sind von Stempel- und Rechtsgebühren befreit, Beschwerden an die Höchstgerichte nicht; §§ 76 bis 78 AVG sind nicht anzuwenden.

**Annahmen:** (1) Beträge in Cent. (2) Die Ausübung des Ermessens (Anrechnung, Verweigerung) ist Eingabe. (3) Wertungen (Pfändbarkeit nach der EO, Erforderlichkeit der Eingabe, wesentliche Voraussetzung der Daten) sind Eingaben ohne Voreinstellung. (4) Ob ein Verfahren „nach diesem Bundesgesetz“ vorliegt, ist Tatsache des Aufrufers.

## Mutationstest

`tools/mutiere.py`, 34 Mutanten, 34 gültig, 34 getötet, 0 überlebt. Gemeldet wurde ein Satz ohne brechenden Mutanten (`verpfaendung_monoton`): Die Werkzeug-Mutanten ändern Konstanten, die Monotonie bleibt dabei erhalten. Handmutant (getötet): In `verpfaendungWirksam` wird `offen` auf `ja` abgebildet; das bricht `verpfaendung_monoton` (und `verpfaendung_beispiele`).

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die neue Definition `befreiungImBeschwerdeverfahrenBVwG`: 9 Mutanten, 9 gültig, 9 getötet, 0 überlebt.

## Nicht modelliert

* @nicht-modelliert art6p69/abs1/satz3: Verweis auf § 321 ASVG (Hilfeleistungspflicht der Versicherungsträger), der auch zwischen den Geschäftsstellen und den Versicherungsträgern gilt; Inhalt und Rechtsfolgen stehen im ASVG.
* @nicht-modelliert art6p69/abs4/satz2: Pflicht des Arbeitsmarktservice, bei der Verwendung der Meldedaten die Datensicherheitsmaßnahmen nach § 14 Abs 2 DSG zu treffen; Verweis auf die Datensicherheit des DSG ohne eigene Rechenregel.
* @nicht-modelliert art6p70/abs1/satz2: Anmerkung des RIS (Fundstelle der Änderung, BGBl. Nr. 261/1967), kein geltender Normtext.
* Die Pfändungsgrenzen der Exekutionsordnung (§ 291b EO), die Folgen eines Verstoßes gegen die Auskunftspflichten (§ 71) und die Rückforderung (§ 25).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67 bis 70 AlVG (Erstattung, Verpfändung, Pflichten gegenüber dem Gericht, Gebührenbefreiung) | `erstattung_beispiele`, `erstattung_nie_ueber_alg`, `verpfaendung_beispiele`, `verpfaendung_monoton`, `pflichten_tabelle`, `gericht_beispiele`

namespace AustrianLawLean.AlVG.Sonderregeln67bis70

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 67: Erstattung an den Sozialhilfeträger -/

/-- § 67 Satz 1 AlVG: Der Betrag, den die regionale Geschäftsstelle dem Sozialhilfeträger erstattet: die Sozialhilfeleistung, jedoch nicht über den Betrag
    des später bewilligten Arbeitslosengeldes (der Notstandshilfe) hinaus (Cent).
    @key art6p67/t1/satz1 -/
def erstattung (sozialhilfe bewilligtesAlg : Nat) : Nat := min sozialhilfe bewilligtesAlg

/-- § 67 Satz 2 AlVG: Die regionale Geschäftsstelle kann dem Arbeitslosen den Erstattungsbetrag auf das Arbeitslosengeld anrechnen (`angerechnet`, Ausübung
    des Ermessens): Dann erhält der Arbeitslose das Arbeitslosengeld abzüglich des Erstattungsbetrags, sonst den vollen Betrag.
    @key art6p67/t1/satz2 -/
def zahlungAnArbeitslosen (alg erstattungsbetrag : Nat) (angerechnet : Bool) : Nat :=
  if angerechnet then alg - erstattungsbetrag else alg

/-- § 67 Satz 3 AlVG: Die regionale Geschäftsstelle kann die Erstattung insoweit verweigern, als sie das Arbeitslosengeld bereits ausgezahlt hat, ohne die
    Vorleistung des Sozialhilfeträgers gekannt zu haben. Der Betrag, der höchstens verweigert werden darf: bei Kenntnis nichts, sonst das Geringere von
    Erstattungsbetrag und bereits ausgezahltem Betrag.
    @key art6p67/t1/satz3 -/
def verweigerbarBis (erstattungsbetrag bereitsAusgezahlt : Nat) (vorleistungGekannt : Bool) : Nat :=
  if vorleistungGekannt then 0 else min erstattungsbetrag bereitsAusgezahlt

/-- **Satz (Beispiele, beidseitig):** Sozialhilfe 800 Euro, Arbeitslosengeld 1000 Euro: 800 Euro; Sozialhilfe 1200, Arbeitslosengeld 1000: 1000 Euro. Mit
    Anrechnung erhält der Arbeitslose 200 statt 1000 Euro. Bei Kenntnis kann nichts verweigert werden; ohne Kenntnis und 300 Euro ausgezahlt höchstens 300 Euro,
    bei 900 Euro ausgezahlt die ganze Erstattung (800 Euro). -/
theorem erstattung_beispiele :
    erstattung 80000 100000 = 80000 ∧ erstattung 120000 100000 = 100000 ∧
    zahlungAnArbeitslosen 100000 80000 true = 20000 ∧ zahlungAnArbeitslosen 100000 80000 false = 100000 ∧
    verweigerbarBis 80000 30000 true = 0 ∧ verweigerbarBis 80000 30000 false = 30000 ∧ verweigerbarBis 80000 90000 false = 80000 := by
  decide

/-- **Satz (nie über das Arbeitslosengeld):** Die Erstattung übersteigt weder die Sozialhilfeleistung noch das Arbeitslosengeld. -/
theorem erstattung_nie_ueber_alg (s a : Nat) : erstattung s a ≤ s ∧ erstattung s a ≤ a := by
  unfold erstattung; omega

/-! ## § 68: Verpfändung und Pfändung -/

/-- § 68 Abs 1 und 2 AlVG: Die pfändbaren Ansprüche auf Leistungen können nur zur Deckung gesetzlicher Unterhaltsansprüche gegen den Anspruchsberechtigten
    rechtswirksam verpfändet werden; wie weit sie pfändbar sind, regelt die Exekutionsordnung (`pfaendbar`, Wertung). `ja`: wirksam verpfändbar; `nein`: nicht;
    `offen`: von der Pfändbarkeit abhängig. Für einen anderen Zweck steht die Unwirksamkeit fest, auch wenn die Pfändbarkeit offen ist.
    @key art6p68/abs1
    @key art6p68/abs2 -/
def verpfaendungWirksam (zweckGesetzlicherUnterhalt : Bool) (pfaendbar : Wertung) : Wertung :=
  if zweckGesetzlicherUnterhalt then pfaendbar else .nein

/-- **Satz (Beispiele, alle Ausgänge):** Für Unterhalt folgt das Ergebnis der Pfändbarkeit (`ja`, `nein`, `offen`); für einen anderen Zweck nie, auch bei
    offener Pfändbarkeit. -/
theorem verpfaendung_beispiele :
    verpfaendungWirksam true .ja = .ja ∧ verpfaendungWirksam true .nein = .nein ∧ verpfaendungWirksam true .offen = .offen ∧
    verpfaendungWirksam false .ja = .nein ∧ verpfaendungWirksam false .offen = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Pfändbarkeit, verfeinert sich das Ergebnis. -/
theorem verpfaendung_monoton (z : Bool) : Monoton (fun w : Wertung => verpfaendungWirksam z w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show verpfaendungWirksam z a = .offen ∨ verpfaendungWirksam z a = verpfaendungWirksam z a'
  rcases h' with rfl | rfl
  · cases z <;> simp [verpfaendungWirksam]
  · exact Or.inr rfl

/-! ## § 69: Rechtshilfe- und Auskunftspflichten -/

/-- Wer nach § 69 verpflichtet ist. -/
inductive Verpflichteter where
  /-- Alle Behörden und Ämter. -/
  | behoerdeAmt
  /-- Die Träger der Sozialversicherung. -/
  | sozialversicherungstraeger
  /-- Der Dachverband der Sozialversicherungsträger. -/
  | dachverband
  /-- Die Urlaubskasse der Arbeiter in der Bauwirtschaft. -/
  | urlaubskasse
  /-- Die gesetzlichen Interessenvertretungen. -/
  | interessenvertretung
  /-- Die Berufsvereinigungen der Dienstgeber und der Dienstnehmer. -/
  | berufsvereinigung
  /-- Die Betriebsinhaber. -/
  | betriebsinhaber
  /-- Die Finanzämter. -/
  | finanzamt
  /-- Die Bundesministerin oder der Bundesminister für Inneres. -/
  | innenminister
  /-- Jede andere Stelle: § 69 ordnet für sie keine Pflicht an. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Art der Pflicht. -/
inductive Pflicht where
  /-- Die Geschäftsstellen in der Erfüllung ihrer Aufgaben unterstützen (Abs 1 Satz 1). -/
  | unterstuetzung
  /-- Gespeicherte Daten automationsunterstützt übermitteln (Abs 1 Satz 2, Abs 3). -/
  | datenuebermittlung
  /-- Die erforderlichen Auskünfte erteilen (Abs 2). -/
  | auskunft
  /-- Meldedaten aus dem Zentralen Melderegister zur Verfügung stellen (Abs 4 Satz 1). -/
  | meldedaten
  deriving DecidableEq, Repr

/-- § 69 Abs 1 bis 4 AlVG: Die Pflichten gegenüber den Landesgeschäftsstellen und den regionalen Geschäftsstellen. Behörden, Ämter, Urlaubskasse, Interessenvertretungen
    und Berufsvereinigungen: Unterstützung; Träger der Sozialversicherung: Unterstützung und Datenübermittlung; Dachverband und Finanzämter: Datenübermittlung;
    Betriebsinhaber: Auskunft; Innenministerium: Meldedaten. Eine leere Liste heißt: § 69 ordnet keine Pflicht an.
    @key art6p69/abs1/satz1
    @key art6p69/abs1/satz2
    @key art6p69/abs2
    @key art6p69/abs3
    @key art6p69/abs4/satz1 -/
def pflichten : Verpflichteter → List Pflicht
  | .behoerdeAmt => [.unterstuetzung]
  | .sozialversicherungstraeger => [.unterstuetzung, .datenuebermittlung]
  | .dachverband => [.datenuebermittlung]
  | .urlaubskasse => [.unterstuetzung]
  | .interessenvertretung => [.unterstuetzung]
  | .berufsvereinigung => [.unterstuetzung]
  | .betriebsinhaber => [.auskunft]
  | .finanzamt => [.datenuebermittlung]
  | .innenminister => [.meldedaten]
  | .sonstige => []

/-- **Satz (Tabelle):** Die Pflichten aller zehn Gruppen, Zeile für Zeile. -/
theorem pflichten_tabelle :
    pflichten .behoerdeAmt = [.unterstuetzung] ∧ pflichten .sozialversicherungstraeger = [.unterstuetzung, .datenuebermittlung] ∧
    pflichten .dachverband = [.datenuebermittlung] ∧ pflichten .urlaubskasse = [.unterstuetzung] ∧
    pflichten .interessenvertretung = [.unterstuetzung] ∧ pflichten .berufsvereinigung = [.unterstuetzung] ∧
    pflichten .betriebsinhaber = [.auskunft] ∧ pflichten .finanzamt = [.datenuebermittlung] ∧
    pflichten .innenminister = [.meldedaten] ∧ pflichten .sonstige = [] := by
  decide

/-- § 69 Abs 5 AlVG: Die Pflichten nach Abs 1 bis 4 bestehen auch gegenüber dem Bundesverwaltungsgericht, soweit die entsprechenden Daten eine wesentliche
    Voraussetzung zur Erfüllung seiner Aufgaben bilden (`wesentlich`, Wertung). `ja`: verpflichtet; `nein`: nicht verpflichtet (keine solche Pflicht oder
    nicht wesentlich); `offen`: von der Wertung abhängig.
    @key art6p69/abs5 -/
def pflichtGegenueberGericht (v : Verpflichteter) (p : Pflicht) (wesentlich : Wertung) : Wertung :=
  if p ∈ pflichten v then wesentlich else .nein

/-- **Satz (Beispiele, alle Ausgänge):** Eine bestehende Pflicht folgt der Wertung; eine Pflicht, die § 69 nicht anordnet, besteht auch gegenüber dem Gericht nicht,
    auch bei offener Wertung. -/
theorem gericht_beispiele :
    pflichtGegenueberGericht .sozialversicherungstraeger .datenuebermittlung .ja = .ja ∧
    pflichtGegenueberGericht .sozialversicherungstraeger .datenuebermittlung .nein = .nein ∧
    pflichtGegenueberGericht .betriebsinhaber .auskunft .offen = .offen ∧
    pflichtGegenueberGericht .betriebsinhaber .datenuebermittlung .offen = .nein ∧
    pflichtGegenueberGericht .sonstige .auskunft .ja = .nein := by
  decide

/-! ## § 70: Gebühren und Kosten im Verfahren -/

/-- Die Art des Schriftstücks, soweit § 70 Abs 1 sie unterscheidet. -/
inductive Schriftstueck where
  /-- Eine Eingabe. -/
  | eingabe
  /-- Eine Beilage zu einer Eingabe. -/
  | beilage
  /-- Eine Ausfertigung. -/
  | ausfertigung
  /-- Eine Niederschrift. -/
  | niederschrift
  /-- Eine Entscheidung. -/
  | entscheidung
  /-- Eine Vollmacht. -/
  | vollmacht
  /-- Ein Zeugnis. -/
  | zeugnis
  /-- Eine Beschwerde an einen Höchstgerichtshof (VwGH, VfGH). -/
  | beschwerdeHoechstgericht
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Satz 1 AlVG: Die im Verfahren nach diesem Bundesgesetz erforderlichen Eingaben und deren Beilagen, Ausfertigungen, Niederschriften, Entscheidungen,
    Vollmachten und Zeugnisse sind von den Stempel- und Rechtsgebühren befreit; nach VwGH 2006/16/0044 nicht Beschwerden an die Höchstgerichte. `erforderlich`:
    Wertung, ob das Schriftstück im Verfahren erforderlich ist. `ja`: befreit; `nein`: nicht befreit; `offen`: von der Wertung abhängig.
    @key art6p70/abs1/satz1 -/
def gebuehrenbefreit (s : Schriftstueck) (erforderlich : Wertung) : Wertung :=
  match s with
  | .beschwerdeHoechstgericht => .nein
  | _ => erforderlich

/-- **Satz (Beispiele, alle Ausgänge):** Ein erforderliches Schriftstück ist befreit, ein nicht erforderliches nicht, ein offenes bleibt offen; eine Beschwerde an
    ein Höchstgericht ist nie befreit. -/
theorem gebuehren_beispiele :
    gebuehrenbefreit .eingabe .ja = .ja ∧ gebuehrenbefreit .vollmacht .nein = .nein ∧ gebuehrenbefreit .zeugnis .offen = .offen ∧
    gebuehrenbefreit .beschwerdeHoechstgericht .ja = .nein ∧ gebuehrenbefreit .beschwerdeHoechstgericht .offen = .nein := by
  decide

/-- § 70 Abs 3 (ab 1. Jänner 2027): Die Befreiung von Gebühren, Verwaltungsabgaben und Barauslagen gilt auch im
    Beschwerdeverfahren vor dem Bundesverwaltungsgericht. Vorher sagt § 70 dazu nichts (`offen`).
    @key art6p70/abs3 -/
def befreiungImBeschwerdeverfahrenBVwG (tag : Grundlagen.Datum) : Wertung := if Grundlagen.Datum.le ⟨2027, 1, 1⟩ tag then .ja else .offen

/-- **Satz (Beispiele, beidseitig):** Ab 1. Jänner 2027 befreit, am Tag davor offen. -/
theorem bvwg_ab_2027 :
    befreiungImBeschwerdeverfahrenBVwG ⟨2026, 12, 31⟩ = .offen ∧ befreiungImBeschwerdeverfahrenBVwG ⟨2027, 1, 1⟩ = .ja := by
  decide

/-- Die Vorschriften des AVG über Kosten, soweit § 70 Abs 2 sie nennt. -/
inductive AvgKostenNorm where
  /-- § 76 AVG. -/
  | p76
  /-- § 77 AVG. -/
  | p77
  /-- § 78 AVG. -/
  | p78
  /-- Eine andere Vorschrift des AVG. -/
  | andere
  deriving DecidableEq, Repr

/-- § 70 Abs 2 AlVG: Die §§ 76, 77 und 78 AVG und die auf Grund dieser Bestimmungen erlassenen Verordnungen sind im Verfahren nach diesem Bundesgesetz nicht
    anzuwenden; für eine andere Vorschrift des AVG sagt Abs 2 nichts (`none`).
    @key art6p70/abs2 -/
def avgKostenAnwendbar : AvgKostenNorm → Option Bool
  | .p76 => some false
  | .p77 => some false
  | .p78 => some false
  | .andere => none

/-- **Satz (Beispiele, beidseitig):** §§ 76, 77 und 78 AVG sind nicht anwendbar; für eine andere Vorschrift ist nichts bestimmt. -/
theorem avg_kosten_nicht_anwendbar :
    avgKostenAnwendbar .p76 = some false ∧ avgKostenAnwendbar .p77 = some false ∧ avgKostenAnwendbar .p78 = some false ∧
    avgKostenAnwendbar .andere = none := by
  decide

end AustrianLawLean.AlVG.Sonderregeln67bis70
