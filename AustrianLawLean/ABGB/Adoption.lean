import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.ABGB.Name

/-!
# Annahme an Kindesstatt: Voraussetzungen, Zustimmung, Anhörung (§§ 191 bis 196 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ABGB § 191 (`NOR40192993`), § 192
(`NOR40192994`), § 193 (`NOR40168299`), § 194 (`NOR40192995`), § 195 (`NOR40192968`), § 196
(`NOR40193043`). Mit `--datum 2028-01-01` abgefragt: dieselben Dokumentnummern, keine bekannte künftige
Fassung.

Zitate:
* **§ 191 Abs 1 ABGB:** „Eine Person kann ein Kind an Kindesstatt annehmen, wenn sie entscheidungsfähig
  ist. Sie kann dabei nicht vertreten werden. Durch die Annahme an Kindesstatt wird die Wahlkindschaft
  begründet.“
* **§ 191 Abs 2 ABGB:** „Ehegatten dürfen in der Regel nur gemeinsam annehmen. Ausnahmen sind zulässig,
  wenn das leibliche Kind des anderen Ehegatten angenommen werden soll, wenn ein Ehegatte nicht annehmen
  kann, weil er die gesetzlichen Voraussetzungen hinsichtlich der Entscheidungsfähigkeit oder des Alters
  nicht erfüllt, wenn sein Aufenthalt seit mindestens einem Jahr unbekannt ist, wenn die Ehegatten seit
  mindestens drei Jahren die eheliche Gemeinschaft aufgegeben haben oder wenn ähnliche und besonders
  gewichtige Gründe die Annahme durch nur einen der Ehegatten rechtfertigen.“
* **§ 191 Abs 3 ABGB:** „Personen, denen die Sorge für das Vermögen des anzunehmenden Wahlkindes durch
  gerichtliche Verfügung anvertraut ist, können dieses so lange nicht annehmen, als sie nicht von dieser
  Pflicht entbunden sind.“
* **§ 192 Abs 1 ABGB:** „Die Annahme an Kindesstatt kommt durch schriftlichen Vertrag zwischen dem
  Annehmenden und dem Wahlkind und durch gerichtliche Bewilligung auf Antrag eines Vertragsteiles
  zustande. Sie wird im Fall ihrer Bewilligung mit dem Zeitpunkt der vertraglichen Willenseinigung
  wirksam.“
* **§ 192 Abs 2 ABGB:** „Ein entscheidungsfähiges Wahlkind schließt den Vertrag selbst ab. Im Zweifel
  wird das Vorliegen der Entscheidungsfähigkeit bei mündigen Minderjährigen auch in Angelegenheiten der
  Annahme an Kindesstatt vermutet.“
* **§ 192 Abs 3 ABGB:** „Ist eine Person nicht entscheidungsfähig, so kann ihr gesetzlicher Vertreter
  für sie den Vertrag abschließen. Verweigert der gesetzliche Vertreter die Einwilligung, so hat das
  Gericht sie auf Antrag des Annehmenden oder des Wahlkindes zu ersetzen, wenn keine gerechtfertigten
  Gründe für die Weigerung vorliegen.“
* **§ 193 ABGB:** „(1) Die Wahleltern müssen das fünfundzwanzigste Lebensjahr vollendet haben. (2)
  Wahlvater und Wahlmutter müssen älter als das Wahlkind sein.“
* **§ 194 Abs 1 ABGB:** „Die Annahme eines minderjährigen Kindes ist zu bewilligen, wenn sie dessen Wohl
  dient und eine dem Verhältnis zwischen leiblichen Eltern und Kindern entsprechende Beziehung besteht
  oder hergestellt werden soll. Ist das Wahlkind volljährig, so ist die Annahme nur zu bewilligen, wenn
  die Antragsteller nachweisen, dass bereits ein enges, der Beziehung zwischen leiblichen Eltern und
  Kindern entsprechendes Verhältnis vorliegt, insbesondere wenn Wahlkind und Annehmender während fünf
  Jahren entweder in häuslicher Gemeinschaft gelebt oder einander in einer vergleichbar engen Gemeinschaft
  Beistand geleistet haben.“
* **§ 194 Abs 2 ABGB:** „Die Bewilligung ist, außer bei Fehlen der Voraussetzungen des Abs. 1, zu
  versagen, wenn ein überwiegendes Anliegen eines leiblichen Kindes des Annehmenden entgegensteht,
  insbesondere dessen Unterhalt oder Erziehung gefährdet wäre; im übrigen sind wirtschaftliche Belange
  nicht zu beachten, außer der Annehmende handelt in der ausschließlichen oder überwiegenden Absicht, ein
  leibliches Kind zu schädigen.“
* **§ 195 Abs 1 ABGB:** „Die Bewilligung darf nur erteilt werden, wenn folgende Personen der Annahme
  zustimmen: 1. die Eltern des minderjährigen Wahlkindes; 2. der Ehegatte oder der eingetragene Partner
  des Annehmenden; 3. der Ehegatte oder der eingetragene Partner des Wahlkindes; 4. das nicht
  entscheidungsfähige volljährige Wahlkind; 5. der gesetzliche Vertreter des minderjährigen Wahlkindes.“
* **§ 195 Abs 2 ABGB:** „Das Zustimmungsrecht nach Abs. 1 entfällt, wenn die zustimmungsberechtigte
  Person als gesetzlicher Vertreter des Wahlkindes den Annahmevertrag geschlossen hat, wenn eine der in
  Abs. 1 Z 1 bis 4 genannten Personen zu einer Äußerung nicht nur vorübergehend unfähig ist oder wenn der
  Aufenthalt einer der in Abs. 1 Z 1 bis 3 genannten Personen seit mindestens sechs Monaten unbekannt ist.“
* **§ 195 Abs 3 ABGB:** „Das Gericht hat die verweigerte Zustimmung einer der in Abs. 1 Z 1 bis 3 und 5
  genannten Personen auf Antrag eines Vertragsteiles zu ersetzen, wenn keine gerechtfertigten Gründe für
  die Weigerung vorliegen.“
* **§ 196 Abs 1 ABGB:** „Ein Recht auf Anhörung haben: 1. das nicht entscheidungsfähige minderjährige
  Wahlkind; 2. die Eltern des volljährigen Wahlkindes; 3. die Pflegeeltern oder der Leiter des Heimes, in
  dem sich das Wahlkind befindet; 4. der Kinder- und Jugendhilfeträger.“
* **§ 196 Abs 2 ABGB:** „Das Anhörungsrecht des in Abs. 1 genannten Wahlkindes entfällt, wenn es zu einer
  Äußerung nicht nur vorübergehend unfähig ist oder durch die Anhörung dessen Wohl gefährdet wäre. Das
  Anhörungsrecht eines sonstigen im Abs. 1 genannten Berechtigten entfällt, wenn er als gesetzlicher
  Vertreter des Wahlkindes den Annahmevertrag geschlossen hat; ferner, wenn er nicht oder nur mit
  unverhältnismäßigen Schwierigkeiten gehört werden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §193"`, `"§194"`, `"§195"`, `"§199"` beim OGH (Justiz). Die meisten
Treffer betreffen frühere Fassungen (§§ 180, 180a, 181 ABGB aF), die Rechtsstellung von Vormund und
Pflegschaft oder die Exekution (RS0003741 zu einer Betriebsliegenschaft) und passen nicht zum heutigen
Wortlaut der Bestimmungen. Einzig einschlägig:
* **OGH RS0108316** (`ECLI:AT:OGH0002:1997:RS0108316`, §§ 191 bis 195), im Wortlaut: „Die
  Untauglichkeitsgründe der §§ 191 bis 195 ABGB sind im Sachwalterschaftsverfahren analog anzuwenden“.
  Das betrifft die Auswahl eines Sachwalters, nicht die Annahme an Kindesstatt; das Modul setzt es nicht
  um und führt es nur als Quelle an.
Zur gemeinsamen Annahme durch eingetragene Partner und Lebensgefährten siehe „Spannungen“ (VfGH
G119-120/2014 und G247/2021). Zum maßgeblichen Zeitpunkt (Issue #36; Abfrage der Rechtssätze zu ABGB
§ 180a am 6. Dezember 2026 und Nachlesen der Entscheidungen im RIS):
* **OGH RS0048768** (3 Ob 509/91, zu § 180a ABGB aF), Beisatz T6 aus **6 Ob 297/05b** vom 16. 2. 2006:
  „Die Voraussetzungen für die Bewilligung einer beantragten Adoption sind nach der Sachlage und
  Rechtslage zum Zeitpunkt der Beschlussfassung erster Instanz zu beurteilen und vom Rechtsmittelgericht
  zu überprüfen.“
* **OGH 2 Ob 201/06g** vom 21. 9. 2006 (zur Volljährigkeit des Wahlkindes, die nach der Antragstellung
  eintrat): „Eine nur auf den Zeitpunkt des Vertragsabschlusses abstellende und daher während des
  Bewilligungsverfahrens eintretende Umstände außer Acht lassende Beurteilung der gesetzlich geforderten
  Voraussetzungen für eine Adoption kommt nicht in Betracht, soferne nicht der ausdrücklich geregelte
  spezielle Fall des Todes des Annehmenden nach Abschluss des Adoptionsvertrages (§ 179a Satz 3 ABGB)
  eintritt“ (Ausnahme, hier nicht modelliert); „nur der Zeitpunkt der gerichtlichen Beschlussfassung
  maßgeblich ist (RIS-Justiz RS0048768 […])“. Der Kern von RS0048768 betrifft die Eltern-Kind-Beziehung
  nach § 180a Abs 1 aF; 6 Ob 297/05b (T6) betrifft die Rechtslage (Übergangsbestimmungen FamErbRÄG 2004),
  2 Ob 201/06g (T7) die Volljährigkeit des Wahlkindes.
  Beide Entscheidungen ergingen zu § 180a ABGB in der Fassung vor dem 2. Erwachsenenschutz-Gesetz; die
  Zweiaktigkeit (Vertrag und Bewilligung, jetzt § 192 Abs 1) ist gleich geblieben (RS0048726, zuletzt
  8 Ob 2/24p, nennt auch § 192 idF 2. ErwSchG). Die Übertragung auf das Mindestalter des § 193 ist
  **Anwendung** der allgemeinen Aussage zu den „gesetzlich geforderten Voraussetzungen“; eine
  Entscheidung ausdrücklich zu § 193 gibt es nicht gefunden.
Sonst keine Rechtsprechung zu den Voraussetzungen der Adoption selbst gefunden; das Modell setzt den
Wortlaut um.

## Spannungen

### Gemeinsame Annahme durch Lebensgefährten: Der VfGH liest § 191 Abs 2 ohne Beschränkung auf Ehegatten, § 200 Abs 1 Z 3 sagt weiter „verheiratet“
**Art:** Höchstgericht

**Wortlaut:** § 191 Abs 2 ABGB: „Ehegatten dürfen in der Regel nur gemeinsam annehmen.“ (`NOR40192993`); § 200 Abs 1 Z 3 ABGB: Widerruf, „wenn das Wahlkind durch mehr als eine Person angenommen worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen“ (`NOR40192997`).

**Rechtsprechung:** VfGH G247/2021, 6. 12. 2021, Pkt 2.5.4: „Der angefochtene §191 Abs2 ABGB enthält – anders als die vom Verfassungsgerichtshof im Verfahren VfSlg 19.942/2014 insofern aufgehobene Vorgängerbestimmung – keine Beschränkung der gemeinsamen Adoption auf Ehegatten.“ Pkt 2.6: „Da die angefochtene Bestimmung somit dahin auszulegen ist, dass sie einer Adoption durch Lebensgefährten – bei Vorliegen der allgemeinen Voraussetzungen – nicht entgegensteht, ist der vorliegende Antrag auf Aufhebung des §191 Abs2 ABGB abzuweisen.“ Zu § 200 Abs 1 Z 3 sagt das Erkenntnis nichts; die Bestimmung kommt nur in der Äußerung der Bundesregierung vor (zum fehlenden untrennbaren Zusammenhang). Eine OGH-Entscheidung zur gemeinsamen Annahme durch Lebensgefährten nach diesem Erkenntnis fand sich nicht (RIS-Volltextsuche, 5. 12. 2026). Der VfGH hatte schon in G119-120/2014 (11. 12. 2014, Pkt 3.3, zur Antragslegitimation, also kein Spruch) bemerkt, Z 3 „verlöre jedoch bei einer allfälligen Aufhebung der zulässigerweise angefochtenen Bestimmungen durch den Verfassungsgerichtshof in Bezug auf eingetragene Partner von vorneherein ihren Anwendungsbereich“.

**Modell:** § 191 Abs 2 folgt dem VfGH: Lebensgefährten und eingetragene Partner sind kein Hindernis (`Paarbeziehung.lebensgefaehrten`, `Paarbeziehung.eingetragenePartner`). Zwei Annehmende ohne jede Paarbeziehung (`keine`) meldet das Modell als Hindernis `mehrereOhnePaarbeziehung`; das ist eine Lesart (der VfGH spricht nur von Personen in Lebensgemeinschaft). Für den Widerruf nach § 200 Abs 1 Z 3 folgt `AdoptionEnde.widerrufsgruende` ebenfalls einer Lesart: Z 3 trifft nur noch Annehmende ohne Paarbeziehung; eine Entscheidung dazu gibt es nicht. Nach dem reinen Wortlaut wäre auch die Annahme durch Lebensgefährten widerrufbar (`AdoptionEnde.widerrufsgruendeWortlaut`). Der Unterschied am Beispiel: `AdoptionEnde.lebensgefaehrten_wortlaut_ne_lesart`.

## Altersberechnung (Konvention)

Das Alter wird mit `Grundlagen.vollendetAmAnfang` bestimmt: Ein Lebensjahr gilt zivilrechtlich mit dem
**Beginn** des Geburtstags als vollendet (§ 903 Satz 1 ABGB, § 902 Abs 2 ABGB, siehe
`Grundlagen/Lebensalter.lean`). Stichtag der Voraussetzungen (Alter nach § 193, Minderjährigkeit des
Wahlkindes nach § 194) ist der Tag der gerichtlichen Beschlussfassung erster Instanz: Nach OGH 2 Ob 201/06g
und 6 Ob 297/05b (RS0048768, siehe Rechtsprechung) sind die Bewilligungsvoraussetzungen nach den
Verhältnissen zu diesem Zeitpunkt zu beurteilen, nicht nach denen beim Vertragsabschluss. Die Annahme
wirkt im Fall der Bewilligung auf den Tag der vertraglichen Willenseinigung zurück (§ 192 Abs 1 Satz 2);
das ändert den Stichtag der Voraussetzungen nicht. Wer den Vertrag abschließt, richtet sich dagegen nach
dem Vertragstag (`Wahlkind.schliesst`).

## Befunde

* **Wer annimmt, muss Jahre und Lebenstage voraushaben (`unter_25_nie_bewilligbar`,
  `nicht_aelter_nie_bewilligbar`):** Mit 25 (nach dem Beginn des 25. Geburtstags) ist die erste Hürde
  genommen, aber der Annehmende muss auch strikt früher geboren sein als das Wahlkind.
* **Ein späterer Stichtag macht nie jünger (`spaeter_nie_zu_jung`).**
* **Ehegatten nur gemeinsam (`einzelner_ehegatte_braucht_ausnahme`):** Ein verheirateter Annehmender
  ohne Ausnahme nach § 191 Abs 2 ist nicht bewilligbar, auch wenn sonst alles stimmt.
* **Zustimmung fehlt oder ist ersetzbar (`verweigerung_ohne_grund_ersetzbar`,
  `volljaehriges_wahlkind_nicht_ersetzbar`):** Verweigert ein Elternteil die Zustimmung ohne
  gerechtfertigte Gründe, kann das Gericht sie ersetzen (§ 195 Abs 3). Das nicht entscheidungsfähige
  volljährige Wahlkind (Z 4) steht nicht in Abs 3: Dessen Zustimmung ist nicht ersetzbar.
* **Zustimmungsrecht entfällt, wenn die Person den Vertrag als gesetzlicher Vertreter selbst geschlossen
  hat (`vertrag_als_vertreter_entfaellt`).** Wer für ein unmündiges Wahlkind den Vertrag schließt, stimmt
  damit schon zu.

**Annahmen:** Wertungen sind dreiwertige Parameter (`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`:
Wohl des Kindes und Beziehung, Nachweis eines engen Verhältnisses, überwiegendes Anliegen eines leiblichen
Kindes, ähnliche und besonders gewichtige Gründe für die Einzelannahme, gerechtfertigte Gründe der Weigerung,
Kindeswohlgefährdung und unverhältnismäßige Schwierigkeiten bei der Anhörung). `Lage.hindernisse` sammelt die
feststehenden Hindernisse, `Lage.offeneHindernisse` die offenen Wertungspunkte, und `Lage.bewilligbar` liefert
eine dreiwertige `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`). Feststehende Hindernisse (Alter,
Altersabstand, Entscheidungsfähigkeit, Vermögenssorge, fehlende Zustimmung, feststehend verneinte
Wertungen) schlagen jede offene Wertung; die Bewilligung selbst bleibt dem Gericht („bewilligbar“ heißt hier
nur: kein Hindernis und kein offener Wertungspunkt im Modell).

## Wertungen (AP 177)

Die acht unbestimmten Rechtsbegriffe und gerichtlichen Wertungsparameter dieses Moduls sind als
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) modelliert — sieben Strukturfelder mit Voreinstellung
`offen`, dazu der Funktionsparameter `weigerungGerechtfertigt` in `einwilligungVertreter` ohne
Voreinstellung (beides nach AGENTS.md 3.2 zulässig):
* `Ausnahme.aehnlicheGruende` (§ 191 Abs 2 Satz 2: „ähnliche und besonders gewichtige Gründe“; früher
  `Bool := false`, stille Verneinung der Ausnahme).
* `einwilligungVertreter` (§ 192 Abs 3 Satz 2: Funktionsparameter `weigerungGerechtfertigt` ohne
  Voreinstellung, „keine gerechtfertigten Gründe für die Weigerung vorliegen“; Ergebnis
  `Einwilligung.ersetzbarkeitOffen` bei Verweigerung mit offener Rechtfertigung).
* `Zustimmungsberechtigter.weigerungGerechtfertigt` (§ 195 Abs 3: „keine gerechtfertigten Gründe für die
  Weigerung vorliegen“; früher `Bool := false`, stille Annahme der Ersetzbarkeit; jetzt
  `Stand.ersetzbarkeitOffen` bei offener Wertung; `Stand.genuegt` bleibt dabei feststehend `false`, weil
  die Zustimmung weder erteilt noch gerichtlich ersetzt ist).
* `Anhoerung.wohlGefaehrdet` (§ 196 Abs 2 Satz 1: „durch die Anhörung dessen Wohl gefährdet wäre“; früher
  `Bool := false`, stille Bejahung des Anhörungsrechts).
* `Anhoerung.unverhaeltnismaessigeSchwierigkeiten` (§ 196 Abs 2 Satz 2: „nur mit unverhältnismäßigen
  Schwierigkeiten gehört werden könnte“; früher `Bool := false`, stille Bejahung des Anhörungsrechts).
* `Lage.wohlUndBeziehung` (§ 194 Abs 1 Satz 1: Wohl des minderjährigen Kindes und dem Eltern-Kind-Verhältnis
  entsprechende Beziehung; früher `Bool := false`, stille Feststellung eines Hindernisses).
* `Lage.engesVerhaeltnisNachgewiesen` (§ 194 Abs 1 Satz 2: Nachweis eines engen, dem Eltern-Kind-Verhältnis
  entsprechenden Verhältnisses beim volljährigen Wahlkind; früher `Bool := false`).
* `Lage.anliegenLeiblichenKindes` (§ 194 Abs 2: „überwiegendes Anliegen eines leiblichen Kindes des
  Annehmenden“; früher `Bool := false`, stille Verneinung eines entgegenstehenden Anliegens).

Alle Auswertungsfunktionen sind mit der früheren Bool-Logik auf entschiedenen Eingaben deckungsgleich,
monoton in der Informationsordnung (`Grundlagen.Wertung.Wertung.Verfeinert`) und exakt (jeder Offen-Ausgang
besitzt zwei entschiedene Verfeinerungen mit verschiedenem Ergebnis): `Ausnahme.vorliegt_monoton`,
`Ausnahme.vorliegt_exakt`, `einwilligungVertreter_monoton`, `einwilligungVertreter_exakt`,
`Zustimmungsberechtigter.stand_monoton`, `Zustimmungsberechtigter.stand_exakt`, `Anhoerung.recht_monoton`,
`Anhoerung.recht_exakt`, `Lage.bewilligbar_monoton`, `Lage.bewilligbar_bestimmt_bleibt`,
`Lage.bewilligbar_exakt`.

**Verbleibende `Bool`-Parameter und ihre Einordnung (Offenlegung nach AGENTS.md 3.2):**
* `Annehmender.entscheidungsfaehig : Bool := true` (Status- und Fähigkeitsparameter zu § 191 Abs 1 Satz 1
  ABGB; Voreinstellung `true` = permissiv, stützt sich für den mindestens 25-jährigen Annehmenden auf die
  gesetzliche Zweifelsvermutung für Volljährige nach § 24 Abs 2 Satz 2 ABGB, wie in `OTPG.Lebendspende`;
  `Wahlkind.entscheidungsfaehigFestgestellt : Option Bool := none` folgt der gesetzlichen Vermutung des
  § 192 Abs 2 Satz 2 ABGB über `ABGB.Name.entscheidungsfaehig`).
* `Annehmender.vermoegenssorgeOffen : Bool := false` (Tatsachen- und Verfahrensparameter zu § 191 Abs 3:
  gerichtliche Betrauung mit der Vermögenssorge ohne Entbindung; Voreinstellung `false` = permissiv).
* `Ausnahme.leiblichesKindDesAnderen : Bool := false` (Tatsachenparameter zu § 191 Abs 2 Satz 2;
  Voreinstellung `false` = streng gegen die Ausnahme).
* `Ausnahme.anderer_nicht_imstande : Bool := false` (umfasst nach § 191 Abs 2 Satz 2 die
  Entscheidungsfähigkeit und das Alter des anderen Ehegatten; bleibt hier als `Bool := false` streng gegen
  die Ausnahme und wird im Zusammenhang mit #672 mitgeführt).
* `Zustimmungsberechtigter.zugestimmt : Bool := false`, `vertragAlsVertreterGeschlossen : Bool := false`,
  `gerichtlichErsetzt : Bool := false` (reine Verfahrens- und Tatsachenparameter zu § 195; streng `false`).
* `Zustimmungsberechtigter.aeusserungDauerhaftUnfaehig : Bool := false`,
  `Anhoerung.aeusserungUnfaehig : Bool := false` (medizinisch-tatsächlicher Status „zu einer Äußerung nicht
  nur vorübergehend unfähig“, § 195 Abs 2, § 196 Abs 2; streng `false` zugunsten des Zustimmungs- bzw.
  Anhörungsrechts).
* `Anhoerung.vertragAlsVertreterGeschlossen : Bool := false` (Verfahrenstatsache zu § 196 Abs 2; streng).
* `einwilligungVertreter`: `erteilt : Bool` (Verfahrenstatsache ohne Voreinstellung).

## Nicht modelliert

* Das Verfahren (AußStrG, Antrag, Rechtsmittel), die Bewilligung selbst, der Tod des Annehmenden nach
  dem Vertrag (§ 192 Abs 1 Satz 3), Genehmigungsfreiheit der Vertretungshandlungen (§ 192 Abs 4).
* Die Rechtsfolgen der Anhörung (§ 196): Das Modell sagt nur, wer ein Recht auf Anhörung hat, nicht,
  was eine unterbliebene Anhörung bewirkt.
* Gemeinsame Annahme durch eingetragene Partner und Lebensgefährten: siehe `## Spannungen`. Das Modell
  kennt die Beziehung der beiden Annehmenden als `Paarbeziehung`; ob zwei Personen ohne jede Paarbeziehung
  gemeinsam annehmen können, ist nicht entschieden (Lesart, siehe unten).
* Die Liste `zustimmungen` füllt der Aufrufer mit den im Einzelfall zustimmungsberechtigten Personen; das
  Modell leitet nicht ab, wer nach § 195 Abs 1 zustimmen müsste. Eine leere Liste heißt: keine
  Zustimmung erforderlich, nicht: Zustimmung liegt vor.
* Die Wahlkindschaft von Nachkommen des Wahlkindes (§ 197 Abs 1: minderjährige Nachkommen im Zeitpunkt
  der Annahme) und alle Wirkungen: siehe `AdoptionWirkung` und `AdoptionEnde`.
* Ausländische Adoptionen, Anerkennung und Haager Adoptionsübereinkommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Adoption

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Beteiligten -/

/-- Eine annehmende Person (§ 191 Abs 1, § 193 Abs 1 ABGB). -/
structure Annehmender where
  /-- Geburtsdatum (für § 193). -/
  geburt : Datum
  /-- § 191 Abs 1 Satz 1: entscheidungsfähig (Statusparameter; Voreinstellung `true` nach der gesetzlichen
      Zweifelsvermutung für Volljährige gemäß § 24 Abs 2 Satz 2 ABGB). -/
  entscheidungsfaehig : Bool := true
  /-- § 191 Abs 3: Ihr ist die Sorge für das Vermögen des Wahlkindes durch gerichtliche Verfügung
      anvertraut und sie ist (noch) nicht davon entbunden (samt Rechnungslegung; Verfahrensparameter,
      Voreinstellung `false` = permissiv). -/
  vermoegenssorgeOffen : Bool := false
  deriving DecidableEq, Repr

/-- § 193 Abs 1 ABGB: Die Wahleltern müssen das 25. Lebensjahr vollendet haben (Konvention siehe Kopf:
    Beginn des Geburtstags). -/
def Annehmender.mindestalter (a : Annehmender) (stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang a.geburt stichtag 25

/-- § 193 Abs 2 ABGB: Wahlvater und Wahlmutter müssen älter als das Wahlkind sein: strikt früher
    geboren (ein Tag Unterschied genügt dem Wortlaut). -/
def Annehmender.aelterAls (a : Annehmender) (kindGeburt : Datum) : Bool :=
  Datum.lt a.geburt kindGeburt

/-- Ausnahmen von der gemeinsamen Annahme durch Ehegatten (§ 191 Abs 2 Satz 2 ABGB). -/
structure Ausnahme where
  /-- Das leibliche Kind des anderen Ehegatten soll angenommen werden (Stiefkindadoption; Tatsache, streng `false`). -/
  leiblichesKindDesAnderen : Bool := false
  /-- Der andere Ehegatte kann nicht annehmen, weil er die Voraussetzungen der Entscheidungsfähigkeit
      oder des Alters nicht erfüllt (Tatsache/Status, streng `false`). -/
  anderer_nicht_imstande : Bool := false
  /-- Monate, seit denen der Aufenthalt des anderen Ehegatten unbekannt ist (mindestens ein Jahr). -/
  aufenthaltUnbekanntMonate : Nat := 0
  /-- Monate, seit denen die Ehegatten die eheliche Gemeinschaft aufgegeben haben (mindestens drei
      Jahre). -/
  gemeinschaftAufgegebenMonate : Nat := 0
  /-- Ähnliche und besonders gewichtige Gründe: gerichtliche Wertung (Voreinstellung `Wertung.offen`, AP 177). -/
  aehnlicheGruende : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ausnahme`: `a'` verfeinert `a`, wenn `aehnlicheGruende` verfeinert wird und alle
    Tatsachenfelder gleich bleiben. -/
def Ausnahme.Verfeinert (a a' : Ausnahme) : Prop :=
  a.leiblichesKindDesAnderen = a'.leiblichesKindDesAnderen ∧
  a.anderer_nicht_imstande = a'.anderer_nicht_imstande ∧
  a.aufenthaltUnbekanntMonate = a'.aufenthaltUnbekanntMonate ∧
  a.gemeinschaftAufgegebenMonate = a'.gemeinschaftAufgegebenMonate ∧
  Wertung.Verfeinert a.aehnlicheGruende a'.aehnlicheGruende

/-- Alle Wertungsfelder einer `Ausnahme` sind entschieden. -/
def Ausnahme.entschieden (a : Ausnahme) : Prop := a.aehnlicheGruende ≠ .offen

/-- § 191 Abs 2 Satz 2 ABGB: Liegt eine der fünf Ausnahmen vor (Kleene-„oder“)? Greift eine der vier
    Tatsachenausnahmen, steht `Wertung.ja` auch bei offenem `aehnlicheGruende` fest. -/
def Ausnahme.vorliegt (a : Ausnahme) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
      decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate)))
    a.aehnlicheGruende

/-- Familienstand des (ersten) Annehmenden. -/
inductive Ehe where
  /-- Nicht verheiratet. -/
  | ledig
  /-- Verheiratet; die Ausnahmen sind für die Einzelannahme zu prüfen. -/
  | verheiratet (ausnahme : Ausnahme)
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ehe`. -/
def Ehe.Verfeinert : Ehe → Ehe → Prop
  | .ledig, .ledig => True
  | .verheiratet a, .verheiratet a' => a.Verfeinert a'
  | _, _ => False

/-- Alle Wertungsfelder in `Ehe` sind entschieden. -/
def Ehe.entschieden : Ehe → Prop
  | .ledig => True
  | .verheiratet a => a.entschieden

/-- Die Beziehung zweier gemeinsam Annehmender zueinander (§ 191 Abs 2, § 200 Abs 1 Z 3). -/
inductive Paarbeziehung where
  /-- Miteinander verheiratet. -/
  | verheiratet
  /-- Eingetragene Partner (VfGH G119-120/2014: das Verbot ist aufgehoben). -/
  | eingetragenePartner
  /-- Lebensgefährten (VfGH G247/2021, Pkt 2.5.4 und 2.6: § 191 Abs 2 steht der Annahme nicht entgegen). -/
  | lebensgefaehrten
  /-- Keine Paarbeziehung. Entschieden ist der Fall nicht; Lesart: wie früher ein Hindernis. -/
  | keine
  deriving DecidableEq, Repr

/-- Der Antrag auf Annahme: ein Annehmender oder zwei gemeinsam Annehmende. -/
structure Antrag where
  erster : Annehmender
  /-- Ein zweiter Annehmender (gemeinsame Annahme). -/
  zweiter : Option Annehmender := none
  /-- Beziehung der beiden Annehmenden (nur für `zweiter = some _`). Verheiratete, eingetragene Partner und
      Lebensgefährten sind kein Hindernis; ohne Paarbeziehung meldet das Modell ein Hindernis (Lesart),
      siehe „Spannungen“. -/
  beziehung : Paarbeziehung := .verheiratet
  /-- Familienstand des ersten Annehmenden, wenn er allein annimmt (§ 191 Abs 2). -/
  ehe : Ehe := .ledig
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Antrag`. -/
def Antrag.Verfeinert (a a' : Antrag) : Prop :=
  a.erster = a'.erster ∧ a.zweiter = a'.zweiter ∧ a.beziehung = a'.beziehung ∧ a.ehe.Verfeinert a'.ehe

/-- Alle Wertungsfelder in `Antrag` sind entschieden. -/
def Antrag.entschieden (a : Antrag) : Prop := a.ehe.entschieden

/-- Das Wahlkind. -/
structure Wahlkind where
  geburt : Datum
  /-- Ergebnis einer Prüfung der Entscheidungsfähigkeit, die die gesetzliche Vermutung ersetzt (zum
      Beispiel bei einem unmündigen oder einem volljährigen Wahlkind ohne Entscheidungsfähigkeit). -/
  entscheidungsfaehigFestgestellt : Option Bool := none
  deriving DecidableEq, Repr

/-- Vollendete Lebensjahre des Wahlkindes am Stichtag (§ 903 Satz 1 ABGB). -/
def Wahlkind.alter (w : Wahlkind) (stichtag : Datum) : Nat := Datum.lebensalter w.geburt stichtag

/-- § 21 Abs 2 ABGB: minderjährig (siehe `Geschaeftsfaehigkeit.minderjaehrig`). -/
def Wahlkind.minderjaehrig (w : Wahlkind) (stichtag : Datum) : Bool :=
  Geschaeftsfaehigkeit.minderjaehrig (w.alter stichtag)

/-- § 192 Abs 2 Satz 2 ABGB: Entscheidungsfähigkeit; bei mündigen Minderjährigen im Zweifel vermutet
    (dieselbe Regel wie `Name.entscheidungsfaehig`, § 156 Abs 2 Satz 2). Volljährige gelten als
    entscheidungsfähig, solange nichts anderes festgestellt ist (§ 865 Abs 1 Satz 2). -/
def Wahlkind.entscheidungsfaehig (w : Wahlkind) (stichtag : Datum) : Bool :=
  ABGB.Name.entscheidungsfaehig (!Geschaeftsfaehigkeit.unmuendig (w.alter stichtag))
    w.entscheidungsfaehigFestgestellt

/-- Wer den Annahmevertrag für das Wahlkind schließt. -/
inductive Vertragsschluss where
  /-- § 192 Abs 2 Satz 1: Das entscheidungsfähige Wahlkind schließt selbst. -/
  | wahlkindSelbst
  /-- § 192 Abs 3 Satz 1: Der gesetzliche Vertreter schließt für das nicht entscheidungsfähige Kind. -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 192 Abs 2 und 3 ABGB: Wer schließt den Vertrag für das Wahlkind? Der Annehmende kann nicht
    vertreten werden (§ 191 Abs 1 Satz 2), deshalb gibt es nur für das Wahlkind eine Vertretung. -/
def Wahlkind.schliesst (w : Wahlkind) (stichtag : Datum) : Vertragsschluss :=
  if w.entscheidungsfaehig stichtag then .wahlkindSelbst else .gesetzlicherVertreter

/-- Einwilligung des gesetzlichen Vertreters zum Vertrag (§ 192 Abs 3 Satz 2). -/
inductive Einwilligung where
  | erteilt
  /-- Verweigert ohne gerechtfertigte Gründe: das Gericht hat sie auf Antrag zu ersetzen. -/
  | ersetzbar
  /-- Verweigert aus gerechtfertigten Gründen: keine Ersetzung. -/
  | verweigertGerechtfertigt
  /-- Verweigert, aber ob gerechtfertigte Gründe vorliegen, ist offen (AP 177). -/
  | ersetzbarkeitOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Einwilligung`: `ersetzbarkeitOffen` wird durch jede Entscheidung verfeinert. -/
def Einwilligung.Verfeinert (a b : Einwilligung) : Prop :=
  a = .ersetzbarkeitOffen ∨ a = b

/-- § 192 Abs 3 Satz 2 ABGB (dreiwertig in `weigerungGerechtfertigt`, AP 177). -/
def einwilligungVertreter (erteilt : Bool) (weigerungGerechtfertigt : Wertung) : Einwilligung :=
  if erteilt then .erteilt
  else match weigerungGerechtfertigt with
    | .ja => .verweigertGerechtfertigt
    | .nein => .ersetzbar
    | .offen => .ersetzbarkeitOffen

/-! ## Zustimmung (§ 195) -/

/-- Wer zustimmen muss (§ 195 Abs 1 Z 1 bis 5). -/
inductive ZArt where
  /-- Z 1: die Eltern des minderjährigen Wahlkindes (jeder Elternteil). -/
  | eltern
  /-- Z 2: Ehegatte oder eingetragener Partner des Annehmenden. -/
  | ehegatteAnnehmender
  /-- Z 3: Ehegatte oder eingetragener Partner des Wahlkindes. -/
  | ehegatteWahlkind
  /-- Z 4: das nicht entscheidungsfähige volljährige Wahlkind. -/
  | wahlkindVolljaehrig
  /-- Z 5: der gesetzliche Vertreter des minderjährigen Wahlkindes. -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 195 Abs 3: Die Zustimmung kann ersetzt werden bei Z 1 bis 3 und 5 (nicht bei Z 4). -/
def ZArt.ersetzbar : ZArt → Bool
  | .wahlkindVolljaehrig => false
  | _ => true

/-- § 195 Abs 2, zweiter Fall: Z 1 bis 4 (nicht der gesetzliche Vertreter). -/
def ZArt.aeusserungRelevant : ZArt → Bool
  | .gesetzlicherVertreter => false
  | _ => true

/-- § 195 Abs 2, dritter Fall: Z 1 bis 3. -/
def ZArt.aufenthaltRelevant : ZArt → Bool
  | .eltern => true
  | .ehegatteAnnehmender => true
  | .ehegatteWahlkind => true
  | _ => false

/-- Eine zustimmungsberechtigte Person und ihre Lage. -/
structure Zustimmungsberechtigter where
  art : ZArt
  /-- Sie hat der Annahme zugestimmt (Verfahrenstatsache, streng `false`). -/
  zugestimmt : Bool := false
  /-- Sie hat als gesetzlicher Vertreter des Wahlkindes den Annahmevertrag geschlossen (Abs 2; Tatsache, streng `false`). -/
  vertragAlsVertreterGeschlossen : Bool := false
  /-- Sie ist zu einer Äußerung nicht nur vorübergehend unfähig (Abs 2; medizinisch-tatsächlicher Status, streng `false`). -/
  aeusserungDauerhaftUnfaehig : Bool := false
  /-- Monate, seit denen ihr Aufenthalt unbekannt ist (Abs 2: mindestens sechs). -/
  aufenthaltUnbekanntMonate : Nat := 0
  /-- Ob die Weigerung gerechtfertigt ist (Abs 3): gerichtliche Wertung (Voreinstellung `Wertung.offen`, AP 177). -/
  weigerungGerechtfertigt : Wertung := .offen
  /-- Das Gericht hat die verweigerte Zustimmung auf Antrag ersetzt (Abs 3; Verfahrenstatsache, streng `false`). -/
  gerichtlichErsetzt : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Zustimmungsberechtigter`. -/
def Zustimmungsberechtigter.Verfeinert (z z' : Zustimmungsberechtigter) : Prop :=
  z.art = z'.art ∧
  z.zugestimmt = z'.zugestimmt ∧
  z.vertragAlsVertreterGeschlossen = z'.vertragAlsVertreterGeschlossen ∧
  z.aeusserungDauerhaftUnfaehig = z'.aeusserungDauerhaftUnfaehig ∧
  z.aufenthaltUnbekanntMonate = z'.aufenthaltUnbekanntMonate ∧
  Wertung.Verfeinert z.weigerungGerechtfertigt z'.weigerungGerechtfertigt ∧
  z.gerichtlichErsetzt = z'.gerichtlichErsetzt

/-- Alle Wertungsfelder eines `Zustimmungsberechtigter` sind entschieden. -/
def Zustimmungsberechtigter.entschieden (z : Zustimmungsberechtigter) : Prop :=
  z.weigerungGerechtfertigt ≠ .offen

/-- Stand der Zustimmung einer Person. -/
inductive Stand where
  /-- Die Person hat zugestimmt. -/
  | erteilt
  /-- Das Gericht hat die Zustimmung ersetzt (§ 195 Abs 3). -/
  | ersetzt
  /-- Das Zustimmungsrecht entfällt (§ 195 Abs 2). -/
  | entfallen
  /-- Nicht erteilt, aber ohne gerechtfertigten Grund verweigert: Ersetzung durch das Gericht auf
      Antrag eines Vertragsteils möglich (§ 195 Abs 3), bisher nicht erfolgt. -/
  | ersetzbar
  /-- Nicht erteilt und nicht ersetzbar (gerechtfertigte Weigerung oder Z 4). -/
  | fehlt
  /-- Nicht erteilt und nicht gerichtlich ersetzt, bei grundsätzlich ersetzbarer Gruppe (Z 1 bis 3, 5),
      aber ob gerechtfertigte Gründe für die Weigerung vorliegen, ist offen (AP 177). Für die Bewilligung
      genügt dieser Stand feststehend nicht (`Stand.genuegt = false`). -/
  | ersetzbarkeitOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Stand`: `ersetzbarkeitOffen` wird durch jede Entscheidung verfeinert. -/
def Stand.Verfeinert (a b : Stand) : Prop :=
  a = .ersetzbarkeitOffen ∨ a = b

/-- § 195 Abs 1 bis 3 ABGB (dreiwertig in `weigerungGerechtfertigt`, AP 177). -/
def Zustimmungsberechtigter.stand (z : Zustimmungsberechtigter) : Stand :=
  if z.zugestimmt then .erteilt
  else if z.vertragAlsVertreterGeschlossen then .entfallen
  else if z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig then .entfallen
  else if z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate) then .entfallen
  else if z.art.ersetzbar then
    if z.gerichtlichErsetzt then .ersetzt
    else match z.weigerungGerechtfertigt with
      | .ja => .fehlt
      | .nein => .ersetzbar
      | .offen => .ersetzbarkeitOffen
  else .fehlt

/-- Reicht der Stand für die Bewilligung (§ 195 Abs 1: „nur erteilt werden, wenn … zustimmen“)?
    Auch `ersetzbarkeitOffen` genügt feststehend nicht (`false`), weil beide möglichen Entscheidungen
    (`ersetzbar` und `fehlt`) mangels gerichtlicher Ersetzung nicht genügen. -/
def Stand.genuegt : Stand → Bool
  | .erteilt => true
  | .ersetzt => true
  | .entfallen => true
  | .ersetzbar => false
  | .fehlt => false
  | .ersetzbarkeitOffen => false

/-! ## Anhörung (§ 196) -/

/-- Wer ein Recht auf Anhörung hat (§ 196 Abs 1 Z 1 bis 4). -/
inductive AnhoerungsArt where
  | wahlkind
  | elternVolljaehrigesWahlkind
  | pflegeelternOderHeimleiter
  | jugendhilfetraeger
  deriving DecidableEq, Repr

/-- Angaben zum Entfallen des Anhörungsrechts (§ 196 Abs 2). -/
structure Anhoerung where
  art : AnhoerungsArt
  /-- Nur Wahlkind: nicht nur vorübergehend zu einer Äußerung unfähig (medizinisch-tatsächlicher Status, streng `false`). -/
  aeusserungUnfaehig : Bool := false
  /-- Nur Wahlkind: Die Anhörung würde sein Wohl gefährden (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  wohlGefaehrdet : Wertung := .offen
  /-- Sonstige: Sie hat als gesetzlicher Vertreter den Vertrag geschlossen (Verfahrenstatsache, streng `false`). -/
  vertragAlsVertreterGeschlossen : Bool := false
  /-- Sonstige: Sie könnte nicht oder nur mit unverhältnismäßigen Schwierigkeiten gehört werden
      (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  unverhaeltnismaessigeSchwierigkeiten : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Anhoerung`. -/
def Anhoerung.Verfeinert (a a' : Anhoerung) : Prop :=
  a.art = a'.art ∧
  a.aeusserungUnfaehig = a'.aeusserungUnfaehig ∧
  Wertung.Verfeinert a.wohlGefaehrdet a'.wohlGefaehrdet ∧
  a.vertragAlsVertreterGeschlossen = a'.vertragAlsVertreterGeschlossen ∧
  Wertung.Verfeinert a.unverhaeltnismaessigeSchwierigkeiten a'.unverhaeltnismaessigeSchwierigkeiten

/-- Alle Wertungsfelder einer `Anhoerung` sind entschieden. -/
def Anhoerung.entschieden (a : Anhoerung) : Prop :=
  a.wohlGefaehrdet ≠ .offen ∧ a.unverhaeltnismaessigeSchwierigkeiten ≠ .offen

/-- § 196 Abs 2 ABGB: Besteht das Anhörungsrecht (noch)? Dreiwertige Kleene-Verknüpfung (AP 177):
    Steht ein tatsächlicher Ausschlussgrund fest (`aeusserungUnfaehig` beim Wahlkind bzw.
    `vertragAlsVertreterGeschlossen` bei Sonstigen), entfällt das Recht (`Wertung.nein`) auch bei offener
    Wertung. -/
def Anhoerung.recht (a : Anhoerung) : Wertung :=
  match a.art with
  | .wahlkind => Wertung.nicht (Wertung.oder (Wertung.ofBool a.aeusserungUnfaehig) a.wohlGefaehrdet)
  | _ => Wertung.nicht (Wertung.oder (Wertung.ofBool a.vertragAlsVertreterGeschlossen)
      a.unverhaeltnismaessigeSchwierigkeiten)

/-- § 196 Abs 1 ABGB: Welche Anhörungsberechtigten gibt es bei diesem Wahlkind? Z 1 nur beim nicht
    entscheidungsfähigen minderjährigen, Z 2 nur beim volljährigen Wahlkind; Z 3 und 4 immer. -/
def anhoerungsArten (w : Wahlkind) (stichtag : Datum) : List AnhoerungsArt :=
  (if w.minderjaehrig stichtag && !w.entscheidungsfaehig stichtag then [AnhoerungsArt.wahlkind] else []) ++
  (if !w.minderjaehrig stichtag then [AnhoerungsArt.elternVolljaehrigesWahlkind] else []) ++
  [AnhoerungsArt.pflegeelternOderHeimleiter, AnhoerungsArt.jugendhilfetraeger]

/-! ## Hindernisse der Bewilligung -/

/-- Grund, aus dem die Bewilligung (im Modell) nicht erteilt werden kann. -/
inductive Hindernis where
  /-- § 191 Abs 1: Der Annehmende ist nicht entscheidungsfähig. -/
  | nichtEntscheidungsfaehig
  /-- § 193 Abs 1: unter 25. -/
  | unter25
  /-- § 193 Abs 2: nicht älter als das Wahlkind. -/
  | nichtAelterAlsWahlkind
  /-- § 191 Abs 3: Sorge für das Vermögen. -/
  | vermoegenssorge
  /-- § 191 Abs 2: Ein Ehegatte nimmt allein an, ohne Ausnahme. -/
  | ehegatteAllein
  /-- Lesart: Mehrere Annehmende ohne jede Paarbeziehung (der VfGH hat G247/2021 nur Lebensgefährten
      entschieden; zur Verbindung mit § 200 Abs 1 Z 3 siehe „Spannungen“). -/
  | mehrereOhnePaarbeziehung
  /-- § 194 Abs 1 Satz 1: Wohl oder Beziehung fehlt (minderjähriges Wahlkind). -/
  | wohlOderBeziehungFehlt
  /-- § 194 Abs 1 Satz 2: kein Nachweis eines engen Verhältnisses (volljähriges Wahlkind). -/
  | keinNachweisEngesVerhaeltnis
  /-- § 194 Abs 2: überwiegendes Anliegen eines leiblichen Kindes des Annehmenden. -/
  | anliegenLeiblichesKind
  /-- § 195: Die Zustimmung einer Person fehlt (ersetzbar oder nicht). -/
  | zustimmungFehlt (art : ZArt)
  deriving DecidableEq, Repr

/-- Die Lage der Annahme am Stichtag (Tag der gerichtlichen Beschlussfassung erster Instanz). -/
structure Lage where
  antrag : Antrag
  wahlkind : Wahlkind
  /-- Tag der gerichtlichen Beschlussfassung über die Bewilligung (erste Instanz): Auf ihn kommt es für
      die Voraussetzungen an (OGH 2 Ob 201/06g, 6 Ob 297/05b, RS0048768), nicht auf den Tag des
      Vertrags. -/
  stichtag : Datum
  zustimmungen : List Zustimmungsberechtigter := []
  /-- § 194 Abs 1 Satz 1: Die Annahme dient dem Wohl des minderjährigen Kindes und eine dem Verhältnis
      zwischen leiblichen Eltern und Kindern entsprechende Beziehung besteht oder soll hergestellt
      werden (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  wohlUndBeziehung : Wertung := .offen
  /-- § 194 Abs 1 Satz 2: Die Antragsteller haben ein enges Verhältnis nachgewiesen (volljähriges
      Wahlkind). Fünf Jahre Gemeinschaft sind nur ein Beispiel („insbesondere“; gerichtliche Wertung,
      Voreinstellung `Wertung.offen`, AP 177). -/
  engesVerhaeltnisNachgewiesen : Wertung := .offen
  /-- § 194 Abs 2: Ein überwiegendes Anliegen eines leiblichen Kindes steht entgegen (gerichtliche
      Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  anliegenLeiblichenKindes : Wertung := .offen
  deriving DecidableEq, Repr

/-- Punktweise Informationsordnung auf einer Liste von Zustimmungsberechtigten. -/
def zustimmungenVerfeinert : List Zustimmungsberechtigter → List Zustimmungsberechtigter → Prop
  | [], [] => True
  | z :: zs, z' :: zs' => z.Verfeinert z' ∧ zustimmungenVerfeinert zs zs'
  | _, _ => False

/-- Informationsordnung auf `Lage`: `l'` verfeinert `l`, wenn alle Wertungsfelder in Antrag,
    Zustimmungsberechtigten und `Lage` verfeinert werden und alle Tatsachenfelder gleich bleiben. -/
def Lage.Verfeinert (l l' : Lage) : Prop :=
  l.antrag.Verfeinert l'.antrag ∧
  l.wahlkind = l'.wahlkind ∧
  l.stichtag = l'.stichtag ∧
  zustimmungenVerfeinert l.zustimmungen l'.zustimmungen ∧
  Wertung.Verfeinert l.wohlUndBeziehung l'.wohlUndBeziehung ∧
  Wertung.Verfeinert l.engesVerhaeltnisNachgewiesen l'.engesVerhaeltnisNachgewiesen ∧
  Wertung.Verfeinert l.anliegenLeiblichenKindes l'.anliegenLeiblichenKindes

/-- Alle Wertungsfelder einer `Lage` sind entschieden. -/
def Lage.entschieden (l : Lage) : Prop :=
  l.antrag.entschieden ∧
  (∀ z ∈ l.zustimmungen, z.entschieden) ∧
  l.wohlUndBeziehung ≠ .offen ∧
  l.engesVerhaeltnisNachgewiesen ≠ .offen ∧
  l.anliegenLeiblichenKindes ≠ .offen

/-- Eine Bedingung als Liste: `[h]` oder `[]`. -/
def wenn (b : Bool) (h : Hindernis) : List Hindernis := if b then [h] else []

/-- Hindernisse in der Person eines Annehmenden (§ 191 Abs 1 und 3, § 193). -/
def Annehmender.hindernisse (a : Annehmender) (w : Wahlkind) (stichtag : Datum) : List Hindernis :=
  wenn (!a.entscheidungsfaehig) .nichtEntscheidungsfaehig ++
  wenn (!a.mindestalter stichtag) .unter25 ++
  wenn (!a.aelterAls w.geburt) .nichtAelterAlsWahlkind ++
  wenn a.vermoegenssorgeOffen .vermoegenssorge

/-- Dreiwertige Prüfung der Zahl und des Familienstands der Annehmenden (§ 191 Abs 2):
    `Wertung.ja` wenn kein Ehe- oder Paarbeziehungshindernis besteht, `Wertung.nein` wenn ein
    Hindernis feststeht, `Wertung.offen` wenn bei Einzelannahme eines Ehegatten nur
    `Ausnahme.aehnlicheGruende` offen ist. -/
def Antrag.eheOk (a : Antrag) : Wertung :=
  match a.zweiter with
  | some _ => Wertung.ofBool (a.beziehung != .keine)
  | none => match a.ehe with
    | .ledig => .ja
    | .verheiratet ausnahme => ausnahme.vorliegt

/-- Feststehende Hindernisse aus der Zahl und dem Familienstand der Annehmenden (§ 191 Abs 2). -/
def Antrag.eheHindernisse (a : Antrag) : List Hindernis :=
  match a.zweiter with
  | some _ => wenn (a.beziehung == .keine) .mehrereOhnePaarbeziehung
  | none => match a.ehe with
    | .ledig => []
    | .verheiratet ausnahme => wenn (ausnahme.vorliegt == .nein) .ehegatteAllein

/-- Offene Prüfungspunkte aus dem Familienstand des Annehmenden (§ 191 Abs 2). -/
def Antrag.offeneEheHindernisse (a : Antrag) : List Hindernis :=
  match a.zweiter with
  | some _ => []
  | none => match a.ehe with
    | .ledig => []
    | .verheiratet ausnahme => wenn (ausnahme.vorliegt == .offen) .ehegatteAllein

/-- Feststehende Hindernisse aus § 194 (Wohl, Beziehung, Anliegen des leiblichen Kindes).
    Offene Wertungen werden hier nicht als feststehendes Hindernis gewertet, sondern in
    `Lage.offeneBeziehungsHindernisse` ausgewiesen (AP 177). -/
def Lage.beziehungsHindernisse (l : Lage) : List Hindernis :=
  (if l.wahlkind.minderjaehrig l.stichtag
   then wenn (l.wohlUndBeziehung == .nein) .wohlOderBeziehungFehlt
   else wenn (l.engesVerhaeltnisNachgewiesen == .nein) .keinNachweisEngesVerhaeltnis) ++
  wenn (l.anliegenLeiblichenKindes == .ja) .anliegenLeiblichesKind

/-- Offene Wertungspunkte aus § 194 (Wohl/Beziehung bzw. enges Verhältnis, Anliegen des leiblichen Kindes). -/
def Lage.offeneBeziehungsHindernisse (l : Lage) : List Hindernis :=
  (if l.wahlkind.minderjaehrig l.stichtag
   then wenn (l.wohlUndBeziehung == .offen) .wohlOderBeziehungFehlt
   else wenn (l.engesVerhaeltnisNachgewiesen == .offen) .keinNachweisEngesVerhaeltnis) ++
  wenn (l.anliegenLeiblichenKindes == .offen) .anliegenLeiblichesKind

/-- Fehlende Zustimmungen (§ 195). Unabhängig von `Zustimmungsberechtigter.weigerungGerechtfertigt`,
    weil sowohl `Stand.ersetzbar` als auch `Stand.fehlt` und `Stand.ersetzbarkeitOffen` mangels
    gerichtlicher Ersetzung nicht genügen. -/
def Lage.zustimmungsHindernisse (l : Lage) : List Hindernis :=
  (l.zustimmungen.filter (fun z => !z.stand.genuegt)).map (fun z => .zustimmungFehlt z.art)

/-- Liefert ausschließlich die **feststehenden** Hindernisse im Modell (§§ 191 bis 195 ABGB). Leer heißt
    nur: kein Hindernis steht fest; ob Wertungen offen sind, zeigt `Lage.offeneHindernisse` bzw.
    `Lage.bewilligbar`. -/
def Lage.hindernisse (l : Lage) : List Hindernis :=
  l.antrag.erster.hindernisse l.wahlkind l.stichtag ++
  (match l.antrag.zweiter with
   | some z => z.hindernisse l.wahlkind l.stichtag
   | none => []) ++
  l.antrag.eheHindernisse ++ l.beziehungsHindernisse ++ l.zustimmungsHindernisse

/-- Alle **offenen Wertungspunkte** der Bewilligungsprüfung (§ 191 Abs 2, § 194 ABGB). Die hier
    wiederverwendeten `Hindernis`-Konstruktoren (z. B. `ehegatteAllein`, `wohlOderBeziehungFehlt`,
    `keinNachweisEngesVerhaeltnis`, `anliegenLeiblichesKind`) bezeichnen ausdrücklich noch offene
    Prüfungspunkte und **keine** feststehenden Hindernisse. -/
def Lage.offeneHindernisse (l : Lage) : List Hindernis :=
  l.antrag.offeneEheHindernisse ++ l.offeneBeziehungsHindernisse

/-- Steht im Modell der Bewilligung nichts entgegen (dreiwertig, AP 177)?
    Feststehende Hindernisse (`Lage.hindernisse`) ergeben stets `Wertung.nein`, auch bei offenen
    Wertungen; fehlen feststehende Hindernisse, aber ist mindestens ein Wertungspunkt in
    `Lage.offeneHindernisse` offen, liefert die Funktion `Wertung.offen`, sonst `Wertung.ja`. -/
def Lage.bewilligbar (l : Lage) : Wertung :=
  if !l.hindernisse.isEmpty then .nein
  else if !l.offeneHindernisse.isEmpty then .offen
  else .ja

/-! ## Sätze: Monotonie, Verhaltenserhalt und Exaktheit (AP 177) -/

/-- Hilfsfunktion: Ersetzt `Wertung.offen` durch `w`, lässt entschiedene Wertungen unverändert. -/
private def entscheideWertung (v w : Wertung) : Wertung :=
  match v with
  | .offen => w
  | _ => v

private theorem entscheideWertung_verfeinert (v w : Wertung) :
    Wertung.Verfeinert v (entscheideWertung v w) := by
  cases v <;> simp [entscheideWertung, Wertung.Verfeinert]

private theorem entscheideWertung_ne_offen (v w : Wertung) (hw : w ≠ .offen) :
    entscheideWertung v w ≠ .offen := by
  cases v <;> simp [entscheideWertung, hw]

private theorem entscheideWertung_ofBool (b : Bool) (w : Wertung) :
    entscheideWertung (Wertung.ofBool b) w = Wertung.ofBool b := by
  cases b <;> rfl

private theorem entscheideWertung_und_ja (a b : Wertung) :
    entscheideWertung (Wertung.und a b) .ja =
      Wertung.und (entscheideWertung a .ja) (entscheideWertung b .ja) := by
  cases a <;> cases b <;> rfl

private theorem entscheideWertung_und_nein (a b : Wertung) :
    entscheideWertung (Wertung.und a b) .nein =
      Wertung.und (entscheideWertung a .nein) (entscheideWertung b .nein) := by
  cases a <;> cases b <;> rfl

private theorem entscheideWertung_oder_ja (a b : Wertung) :
    entscheideWertung (Wertung.oder a b) .ja =
      Wertung.oder (entscheideWertung a .ja) (entscheideWertung b .ja) := by
  cases a <;> cases b <;> rfl

private theorem entscheideWertung_oder_nein (a b : Wertung) :
    entscheideWertung (Wertung.oder a b) .nein =
      Wertung.oder (entscheideWertung a .nein) (entscheideWertung b .nein) := by
  cases a <;> cases b <;> rfl

private theorem entscheideWertung_nicht_ja (a : Wertung) :
    entscheideWertung (Wertung.nicht a) .ja = Wertung.nicht (entscheideWertung a .nein) := by
  cases a <;> rfl

private theorem entscheideWertung_nicht_nein (a : Wertung) :
    entscheideWertung (Wertung.nicht a) .nein = Wertung.nicht (entscheideWertung a .ja) := by
  cases a <;> rfl

private theorem isEmpty_append {α : Type} (xs ys : List α) :
    (xs ++ ys).isEmpty = (xs.isEmpty && ys.isEmpty) := by
  cases xs <;> rfl

/-- **Satz (Verhaltenserhalt, `Ausnahme.vorliegt`, AP 177):** Bei entschiedener Wertung
    `aehnlicheGruende = Wertung.ofBool b` stimmt `Ausnahme.vorliegt` exakt mit der früheren
    Bool-Logik überein. -/
theorem Ausnahme.vorliegt_entschieden (a : Ausnahme) (b : Bool) (h : a.aehnlicheGruende = Wertung.ofBool b) :
    a.vorliegt = Wertung.ofBool (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
      decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate) || b) := by
  unfold Ausnahme.vorliegt
  rw [h, (Wertung.bool_vertraeglich _ b).2.1]

/-- **Satz (Monotonie, `Ausnahme.vorliegt`, AP 177).** -/
theorem Ausnahme.vorliegt_monoton {a a' : Ausnahme} (h : a.Verfeinert a') :
    Wertung.Verfeinert a.vorliegt a'.vorliegt := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  unfold Ausnahme.vorliegt
  rw [← h1, ← h2, ← h3, ← h4]
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) h5

/-- **Satz (bestimmt bleibt bestimmt, `Ausnahme.vorliegt`, AP 177).** -/
theorem Ausnahme.vorliegt_bestimmt_bleibt {a a' : Ausnahme} (h : a.Verfeinert a')
    (hb : a.vorliegt ≠ .offen) : a'.vorliegt = a.vorliegt :=
  (Wertung.gleich_wenn_bestimmt (Ausnahme.vorliegt_monoton h) hb).symm

/-- **Satz (Exaktheit, `Ausnahme.vorliegt`, AP 177):** Liefert `Ausnahme.vorliegt` `Wertung.offen`, so
    existieren zwei entschiedene Verfeinerungen mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem Ausnahme.vorliegt_exakt (a : Ausnahme) (ho : a.vorliegt = .offen) :
    ∃ a1 a2 : Ausnahme, a.Verfeinert a1 ∧ a.Verfeinert a2 ∧ a1.entschieden ∧ a2.entschieden ∧
      a1.vorliegt = .ja ∧ a2.vorliegt = .nein := by
  have hparts : (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
      decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate)) = false ∧
      a.aehnlicheGruende = .offen := by
    unfold Ausnahme.vorliegt at ho
    cases hf : (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
      decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate)) <;>
      cases ha : a.aehnlicheGruende <;>
      simp_all [Wertung.ofBool, Wertung.oder]
  refine ⟨{ a with aehnlicheGruende := .ja }, { a with aehnlicheGruende := .nein },
    ⟨rfl, rfl, rfl, rfl, by rw [hparts.2]; exact Wertung.offen_verfeinert _⟩,
    ⟨rfl, rfl, rfl, rfl, by rw [hparts.2]; exact Wertung.offen_verfeinert _⟩,
    by simp [Ausnahme.entschieden], by simp [Ausnahme.entschieden], ?_, ?_⟩
  · unfold Ausnahme.vorliegt; simp [hparts.1, Wertung.ofBool, Wertung.oder]
  · unfold Ausnahme.vorliegt; simp [hparts.1, Wertung.ofBool, Wertung.oder]

/-- **Satz (Verhaltenserhalt, `einwilligungVertreter`, AP 177).** -/
theorem einwilligungVertreter_entschieden (erteilt weigerungGerechtfertigt : Bool) :
    einwilligungVertreter erteilt (Wertung.ofBool weigerungGerechtfertigt) =
      (if erteilt then .erteilt else if weigerungGerechtfertigt then .verweigertGerechtfertigt else .ersetzbar) := by
  cases erteilt <;> cases weigerungGerechtfertigt <;> rfl

/-- **Satz (Monotonie, `einwilligungVertreter`, AP 177).** -/
theorem einwilligungVertreter_monoton (erteilt : Bool) {w w' : Wertung} (hw : Wertung.Verfeinert w w') :
    Einwilligung.Verfeinert (einwilligungVertreter erteilt w) (einwilligungVertreter erteilt w') := by
  cases erteilt <;> cases w <;> cases w' <;> simp_all [einwilligungVertreter, Einwilligung.Verfeinert, Wertung.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `einwilligungVertreter`, AP 177).** -/
theorem einwilligungVertreter_bestimmt_bleibt (erteilt : Bool) {w w' : Wertung} (hw : Wertung.Verfeinert w w')
    (hb : einwilligungVertreter erteilt w ≠ .ersetzbarkeitOffen) :
    einwilligungVertreter erteilt w' = einwilligungVertreter erteilt w := by
  rcases einwilligungVertreter_monoton erteilt hw with h | h
  · exact absurd h hb
  · exact h.symm

/-- **Satz (Exaktheit, `einwilligungVertreter`, AP 177).** -/
theorem einwilligungVertreter_exakt (erteilt : Bool) (w : Wertung)
    (ho : einwilligungVertreter erteilt w = .ersetzbarkeitOffen) :
    ∃ w1 w2 : Wertung, Wertung.Verfeinert w w1 ∧ Wertung.Verfeinert w w2 ∧ w1 ≠ .offen ∧ w2 ≠ .offen ∧
      einwilligungVertreter erteilt w1 = .verweigertGerechtfertigt ∧
      einwilligungVertreter erteilt w2 = .ersetzbar := by
  cases erteilt
  · cases w
    · simp [einwilligungVertreter] at ho
    · simp [einwilligungVertreter] at ho
    · exact ⟨Wertung.ja, Wertung.nein, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _,
        by decide, by decide, rfl, rfl⟩
  · simp [einwilligungVertreter] at ho

/-- **Satz (Verhaltenserhalt, `Zustimmungsberechtigter.stand`, AP 177).** -/
theorem Zustimmungsberechtigter.stand_entschieden (z : Zustimmungsberechtigter) (b : Bool)
    (h : z.weigerungGerechtfertigt = Wertung.ofBool b) :
    z.stand =
      (if z.zugestimmt then .erteilt
       else if z.vertragAlsVertreterGeschlossen then .entfallen
       else if z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig then .entfallen
       else if z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate) then .entfallen
       else if z.art.ersetzbar then
         if z.gerichtlichErsetzt then .ersetzt else if b then .fehlt else .ersetzbar
       else .fehlt) := by
  unfold Zustimmungsberechtigter.stand
  rw [h]
  cases b <;> rfl

/-- **Satz (Monotonie, `Zustimmungsberechtigter.stand`, AP 177).** -/
theorem Zustimmungsberechtigter.stand_monoton {z z' : Zustimmungsberechtigter} (h : z.Verfeinert z') :
    Stand.Verfeinert z.stand z'.stand := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := h
  unfold Zustimmungsberechtigter.stand
  rw [← h1, ← h2, ← h3, ← h4, ← h5, ← h7]
  cases z.zugestimmt
  · cases z.vertragAlsVertreterGeschlossen
    · cases (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig)
      · cases (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate))
        · cases z.art.ersetzbar
          · exact Or.inr rfl
          · cases z.gerichtlichErsetzt
            · cases hw1 : z.weigerungGerechtfertigt <;> cases hw2 : z'.weigerungGerechtfertigt <;>
                simp_all [Stand.Verfeinert, Wertung.Verfeinert]
            · exact Or.inr rfl
        · exact Or.inr rfl
      · exact Or.inr rfl
    · exact Or.inr rfl
  · exact Or.inr rfl

/-- **Satz (bestimmt bleibt bestimmt, `Zustimmungsberechtigter.stand`, AP 177).** -/
theorem Zustimmungsberechtigter.stand_bestimmt_bleibt {z z' : Zustimmungsberechtigter} (h : z.Verfeinert z')
    (hb : z.stand ≠ .ersetzbarkeitOffen) : z'.stand = z.stand := by
  rcases Zustimmungsberechtigter.stand_monoton h with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (Exaktheit, `Zustimmungsberechtigter.stand`, AP 177).** -/
theorem Zustimmungsberechtigter.stand_exakt (z : Zustimmungsberechtigter) (ho : z.stand = .ersetzbarkeitOffen) :
    ∃ z1 z2 : Zustimmungsberechtigter, z.Verfeinert z1 ∧ z.Verfeinert z2 ∧ z1.entschieden ∧ z2.entschieden ∧
      z1.stand = .fehlt ∧ z2.stand = .ersetzbar := by
  have hcond : z.zugestimmt = false ∧ z.vertragAlsVertreterGeschlossen = false ∧
      (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig) = false ∧
      (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate)) = false ∧
      z.art.ersetzbar = true ∧ z.gerichtlichErsetzt = false ∧ z.weigerungGerechtfertigt = .offen := by
    unfold Zustimmungsberechtigter.stand at ho
    cases h1 : z.zugestimmt
    · cases h2 : z.vertragAlsVertreterGeschlossen
      · cases h3 : (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig)
        · cases h4 : (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate))
          · cases h5 : z.art.ersetzbar
            · simp [h1, h2, h3, h4, h5] at ho
            · cases h6 : z.gerichtlichErsetzt
              · cases h7 : z.weigerungGerechtfertigt <;> simp_all
              · simp [h1, h2, h3, h4, h5, h6] at ho
          · simp [h1, h2, h3, h4] at ho
        · simp [h1, h2, h3] at ho
      · simp [h1, h2] at ho
    · simp [h1] at ho
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hcond
  refine ⟨{ z with weigerungGerechtfertigt := .ja }, { z with weigerungGerechtfertigt := .nein },
    ⟨rfl, rfl, rfl, rfl, rfl, by rw [h7]; exact Wertung.offen_verfeinert _, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl, by rw [h7]; exact Wertung.offen_verfeinert _, rfl⟩,
    by simp [Zustimmungsberechtigter.entschieden], by simp [Zustimmungsberechtigter.entschieden], ?_, ?_⟩
  · unfold Zustimmungsberechtigter.stand; simp [h1, h2, h3, h4, h5, h6]
  · unfold Zustimmungsberechtigter.stand; simp [h1, h2, h3, h4, h5, h6]

/-- **Satz (`Stand.genuegt` ist unabhängig von `weigerungGerechtfertigt`):** Verfeinerung eines
    `Zustimmungsberechtigter` ändert `stand.genuegt` nie. -/
theorem Zustimmungsberechtigter.genuegt_invariant {z z' : Zustimmungsberechtigter} (h : z.Verfeinert z') :
    z'.stand.genuegt = z.stand.genuegt := by
  obtain ⟨h1, h2, h3, h4, h5, _, h7⟩ := h
  unfold Zustimmungsberechtigter.stand
  rw [← h1, ← h2, ← h3, ← h4, ← h5, ← h7]
  cases z.zugestimmt
  · cases z.vertragAlsVertreterGeschlossen
    · cases (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig)
      · cases (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate))
        · cases z.art.ersetzbar
          · rfl
          · cases z.gerichtlichErsetzt
            · cases z.weigerungGerechtfertigt <;> cases z'.weigerungGerechtfertigt <;> rfl
            · rfl
        · rfl
      · rfl
    · rfl
  · rfl

/-- **Satz (Verhaltenserhalt, `Anhoerung.recht`, AP 177).** -/
theorem Anhoerung.recht_entschieden (a : Anhoerung) (bw bu : Bool)
    (hw : a.wohlGefaehrdet = Wertung.ofBool bw) (hu : a.unverhaeltnismaessigeSchwierigkeiten = Wertung.ofBool bu) :
    a.recht = Wertung.ofBool (match a.art with
      | .wahlkind => !(a.aeusserungUnfaehig || bw)
      | _ => !(a.vertragAlsVertreterGeschlossen || bu)) := by
  unfold Anhoerung.recht
  cases a.art
  · rw [hw]; cases a.aeusserungUnfaehig <;> cases bw <;> rfl
  · rw [hu]; cases a.vertragAlsVertreterGeschlossen <;> cases bu <;> rfl
  · rw [hu]; cases a.vertragAlsVertreterGeschlossen <;> cases bu <;> rfl
  · rw [hu]; cases a.vertragAlsVertreterGeschlossen <;> cases bu <;> rfl

/-- **Satz (Monotonie, `Anhoerung.recht`, AP 177).** -/
theorem Anhoerung.recht_monoton {a a' : Anhoerung} (h : a.Verfeinert a') :
    Wertung.Verfeinert a.recht a'.recht := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  unfold Anhoerung.recht
  rw [← h1, ← h2, ← h4]
  cases a.art
  · exact Wertung.nicht_mono (Wertung.oder_mono (Wertung.verfeinert_refl _) h3)
  · exact Wertung.nicht_mono (Wertung.oder_mono (Wertung.verfeinert_refl _) h5)
  · exact Wertung.nicht_mono (Wertung.oder_mono (Wertung.verfeinert_refl _) h5)
  · exact Wertung.nicht_mono (Wertung.oder_mono (Wertung.verfeinert_refl _) h5)

/-- **Satz (bestimmt bleibt bestimmt, `Anhoerung.recht`, AP 177).** -/
theorem Anhoerung.recht_bestimmt_bleibt {a a' : Anhoerung} (h : a.Verfeinert a')
    (hb : a.recht ≠ .offen) : a'.recht = a.recht :=
  (Wertung.gleich_wenn_bestimmt (Anhoerung.recht_monoton h) hb).symm

/-- **Satz (Exaktheit, `Anhoerung.recht`, AP 177).** -/
theorem Anhoerung.recht_exakt (a : Anhoerung) (ho : a.recht = .offen) :
    ∃ a1 a2 : Anhoerung, a.Verfeinert a1 ∧ a.Verfeinert a2 ∧ a1.entschieden ∧ a2.entschieden ∧
      a1.recht = .ja ∧ a2.recht = .nein := by
  refine ⟨{ a with wohlGefaehrdet := entscheideWertung a.wohlGefaehrdet .nein,
                   unverhaeltnismaessigeSchwierigkeiten := entscheideWertung a.unverhaeltnismaessigeSchwierigkeiten .nein },
          { a with wohlGefaehrdet := entscheideWertung a.wohlGefaehrdet .ja,
                   unverhaeltnismaessigeSchwierigkeiten := entscheideWertung a.unverhaeltnismaessigeSchwierigkeiten .ja },
          ⟨rfl, rfl, entscheideWertung_verfeinert _ _, rfl, entscheideWertung_verfeinert _ _⟩,
          ⟨rfl, rfl, entscheideWertung_verfeinert _ _, rfl, entscheideWertung_verfeinert _ _⟩,
          ⟨entscheideWertung_ne_offen _ _ (by decide), entscheideWertung_ne_offen _ _ (by decide)⟩,
          ⟨entscheideWertung_ne_offen _ _ (by decide), entscheideWertung_ne_offen _ _ (by decide)⟩,
          ?_, ?_⟩
  · unfold Anhoerung.recht at ho ⊢
    cases ha : a.art <;> simp only [ha] at ho ⊢
    · cases h1 : a.aeusserungUnfaehig <;> cases h2 : a.wohlGefaehrdet <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
  · unfold Anhoerung.recht at ho ⊢
    cases ha : a.art <;> simp only [ha] at ho ⊢
    · cases h1 : a.aeusserungUnfaehig <;> cases h2 : a.wohlGefaehrdet <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]
    · cases h1 : a.vertragAlsVertreterGeschlossen <;> cases h2 : a.unverhaeltnismaessigeSchwierigkeiten <;>
        simp_all [entscheideWertung, Wertung.ofBool, Wertung.oder, Wertung.nicht]

/-- Hilfssatz: `Antrag.eheOk` ist monoton in der Informationsordnung. -/
theorem Antrag.eheOk_monoton {a a' : Antrag} (h : a.Verfeinert a') :
    Wertung.Verfeinert a.eheOk a'.eheOk := by
  obtain ⟨_, h2, h3, h4⟩ := h
  unfold Antrag.eheOk
  rw [← h2, ← h3]
  cases a.zweiter with
  | some _ => exact Wertung.verfeinert_refl _
  | none =>
      cases he1 : a.ehe <;> cases he2 : a'.ehe <;> rw [he1, he2] at h4
      · exact Wertung.verfeinert_refl _
      · exact False.elim h4
      · exact False.elim h4
      · exact Ausnahme.vorliegt_monoton h4

private theorem zustimmungsHindernisse_invariant {zs zs' : List Zustimmungsberechtigter}
    (h : zustimmungenVerfeinert zs zs') :
    (zs'.filter (fun z => !z.stand.genuegt)).map (fun z => Hindernis.zustimmungFehlt z.art) =
    (zs.filter (fun z => !z.stand.genuegt)).map (fun z => Hindernis.zustimmungFehlt z.art) := by
  induction zs generalizing zs' with
  | nil =>
      cases zs' with
      | nil => rfl
      | cons _ _ => exact False.elim h
  | cons z rest ih =>
      cases zs' with
      | nil => exact False.elim h
      | cons z' rest' =>
          obtain ⟨hz, hrest⟩ := h
          have hg := Zustimmungsberechtigter.genuegt_invariant hz
          have ha : z.art = z'.art := hz.1
          cases hgen : (!z.stand.genuegt) <;>
            simp [List.filter, hg, ha, hgen, ih hrest]

private theorem Antrag.eheHindernisse_isEmpty (a : Antrag) :
    a.eheHindernisse.isEmpty = (a.eheOk != .nein) ∧
    a.offeneEheHindernisse.isEmpty = (a.eheOk != .offen) := by
  unfold Antrag.eheHindernisse Antrag.offeneEheHindernisse Antrag.eheOk
  cases a.zweiter with
  | some _ => cases a.beziehung <;> exact ⟨rfl, rfl⟩
  | none =>
      cases a.ehe with
      | ledig => exact ⟨rfl, rfl⟩
      | verheiratet ausnahme =>
          cases hv : ausnahme.vorliegt <;> simp [hv, wenn]

/-- Hilfssatz: `Lage.bewilligbar` ist exakt die Kleene-Konjunktion aller feststehenden Tatsachenhürden,
    `Antrag.eheOk`, der Beziehungs- und Nachweiswertung (§ 194 Abs 1) und der Verneinung von
    `anliegenLeiblichenKindes` (§ 194 Abs 2). -/
theorem Lage.bewilligbar_eq_kleene (l : Lage) :
    l.bewilligbar =
      Wertung.und
        (Wertung.ofBool
          ((l.antrag.erster.hindernisse l.wahlkind l.stichtag).isEmpty &&
           (match l.antrag.zweiter with
            | some z => (z.hindernisse l.wahlkind l.stichtag).isEmpty
            | none => true) &&
           l.zustimmungsHindernisse.isEmpty))
        (Wertung.und l.antrag.eheOk
          (Wertung.und
            (if l.wahlkind.minderjaehrig l.stichtag then l.wohlUndBeziehung else l.engesVerhaeltnisNachgewiesen)
            (Wertung.nicht l.anliegenLeiblichenKindes))) := by
  have he := l.antrag.eheHindernisse_isEmpty
  unfold Lage.bewilligbar Lage.hindernisse Lage.offeneHindernisse
    Lage.beziehungsHindernisse Lage.offeneBeziehungsHindernisse
  simp only [isEmpty_append, he.1, he.2]
  have h2e : (match l.antrag.zweiter with
              | some z => z.hindernisse l.wahlkind l.stichtag
              | none => []).isEmpty =
             (match l.antrag.zweiter with
              | some z => (z.hindernisse l.wahlkind l.stichtag).isEmpty
              | none => true) := by
    cases l.antrag.zweiter <;> rfl
  rw [h2e]
  cases (l.antrag.erster.hindernisse l.wahlkind l.stichtag).isEmpty <;>
    cases (match l.antrag.zweiter with | some z => (z.hindernisse l.wahlkind l.stichtag).isEmpty | none => true) <;>
    cases l.zustimmungsHindernisse.isEmpty <;>
    cases l.antrag.eheOk <;>
    cases l.wahlkind.minderjaehrig l.stichtag <;>
    cases l.wohlUndBeziehung <;> cases l.engesVerhaeltnisNachgewiesen <;>
    cases l.anliegenLeiblichenKindes <;> rfl

/-- **Satz (Monotonie, `Lage.bewilligbar`, AP 177):** Verfeinerung der Wertungen verfeinert `Lage.bewilligbar`. -/
theorem Lage.bewilligbar_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Wertung.Verfeinert l.bewilligbar l'.bewilligbar := by
  have he := Antrag.eheOk_monoton h.1
  obtain ⟨ha, hw, hs, hz, hwb, hev, han⟩ := h
  have hz' : l'.zustimmungsHindernisse = l.zustimmungsHindernisse :=
    zustimmungsHindernisse_invariant hz
  rw [Lage.bewilligbar_eq_kleene l, Lage.bewilligbar_eq_kleene l',
      ← ha.1, ← ha.2.1, ← hw, ← hs, hz']
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono he
      (Wertung.und_mono (by cases l.wahlkind.minderjaehrig l.stichtag <;> assumption)
        (Wertung.nicht_mono han)))

/-- **Satz (bestimmt bleibt bestimmt, `Lage.bewilligbar`, AP 177):** Steht `Lage.bewilligbar` trotz offener
    Wertungen schon fest (`ja` oder `nein`), bleibt es bei jeder Verfeinerung unverändert. -/
theorem Lage.bewilligbar_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l')
    (hb : l.bewilligbar ≠ .offen) : l'.bewilligbar = l.bewilligbar :=
  (Wertung.gleich_wenn_bestimmt (Lage.bewilligbar_monoton h) hb).symm

/-- **Satz (Monotonie feststehender Hindernisse, AP 177):** Ein feststehendes Hindernis in `Lage.hindernisse`
    verschwindet durch keine Verfeinerung offener Wertungen. -/
theorem Lage.hindernisse_monoton {l l' : Lage} (h : l.Verfeinert l') {x : Hindernis}
    (hx : x ∈ l.hindernisse) : x ∈ l'.hindernisse := by
  obtain ⟨ha, hw, hs, hz, hwb, hev, han⟩ := h
  have hz' : l'.zustimmungsHindernisse = l.zustimmungsHindernisse :=
    zustimmungsHindernisse_invariant hz
  have he : ∀ y, y ∈ l.antrag.eheHindernisse → y ∈ l'.antrag.eheHindernisse := by
    intro y hy
    obtain ⟨_, h2, h3, h4⟩ := ha
    unfold Antrag.eheHindernisse at hy ⊢
    rw [← h2, ← h3]
    cases hz2 : l.antrag.zweiter with
    | some _ => simpa [hz2] using hy
    | none =>
        simp only [hz2] at hy
        cases he1 : l.antrag.ehe <;> cases he2 : l'.antrag.ehe <;> rw [he1, he2] at h4
        · simp [he1] at hy
        · exact False.elim h4
        · exact False.elim h4
        · simp only [he1] at hy
          rename_i a a'
          have hm := Ausnahme.vorliegt_monoton h4
          cases hv1 : a.vorliegt <;> cases hv2 : a'.vorliegt <;>
            simp_all [wenn, Wertung.Verfeinert]
  have hb : ∀ y, y ∈ l.beziehungsHindernisse → y ∈ l'.beziehungsHindernisse := by
    intro y hy
    unfold Lage.beziehungsHindernisse at hy ⊢
    rw [← hw, ← hs]
    simp only [List.mem_append] at hy ⊢
    rcases hy with hy1 | hy2
    · left
      cases hm : l.wahlkind.minderjaehrig l.stichtag <;> simp only [hm] at hy1 ⊢
      · cases h1 : l.engesVerhaeltnisNachgewiesen <;> cases h2 : l'.engesVerhaeltnisNachgewiesen <;>
          simp_all [wenn, Wertung.Verfeinert]
      · cases h1 : l.wohlUndBeziehung <;> cases h2 : l'.wohlUndBeziehung <;>
          simp_all [wenn, Wertung.Verfeinert]
    · right
      cases h1 : l.anliegenLeiblichenKindes <;> cases h2 : l'.anliegenLeiblichenKindes <;>
        simp_all [wenn, Wertung.Verfeinert]
  unfold Lage.hindernisse at hx ⊢
  rw [← ha.1, ← ha.2.1, ← hw, ← hs, hz']
  simp only [List.mem_append] at hx ⊢
  rcases hx with (((hx | hx) | hx) | hx) | hx
  · exact Or.inl (Or.inl (Or.inl (Or.inl hx)))
  · exact Or.inl (Or.inl (Or.inl (Or.inr hx)))
  · exact Or.inl (Or.inl (Or.inr (he x hx)))
  · exact Or.inl (Or.inr (hb x hx))
  · exact Or.inr hx

/-- **Satz (offener Punkt verhindert `Wertung.ja`, AP 177):** Besteht mindestens ein offener Wertungspunkt,
    ist `Lage.bewilligbar` nie `Wertung.ja`. -/
theorem Lage.offen_nie_bewilligbar (l : Lage) (ho : l.offeneHindernisse ≠ []) :
    l.bewilligbar ≠ .ja := by
  unfold Lage.bewilligbar
  cases hl : l.hindernisse.isEmpty
  · simp
  · cases ho' : l.offeneHindernisse with
    | nil => exact absurd ho' ho
    | cons _ _ => simp

/-- **Satz (Verhaltenserhalt, `Lage.bewilligbar`, AP 177):** Sind alle Wertungsfelder in `l` entschieden,
    gibt es keinen offenen Wertungspunkt (`offeneHindernisse = []`) und `bewilligbar` entspricht exakt
    `Wertung.ofBool l.hindernisse.isEmpty`. -/
theorem Lage.bewilligbar_entschieden (l : Lage) (he : l.entschieden) :
    l.offeneHindernisse = [] ∧ l.bewilligbar = Wertung.ofBool l.hindernisse.isEmpty := by
  obtain ⟨ha, _, hwb, hev, han⟩ := he
  have hoe : l.antrag.offeneEheHindernisse = [] := by
    unfold Antrag.offeneEheHindernisse
    cases l.antrag.zweiter with
    | some _ => rfl
    | none =>
        cases he1 : l.antrag.ehe with
        | ledig => rfl
        | verheiratet a =>
            have ha' : a.aehnlicheGruende ≠ .offen := by
              simpa [Antrag.entschieden, Ehe.entschieden, Ausnahme.entschieden, he1] using ha
            unfold Ausnahme.vorliegt
            cases ha2 : a.aehnlicheGruende
            · cases hf : (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
                decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate)) <;>
                simp [hf, ha2, Wertung.ofBool, Wertung.oder, wenn]
            · cases hf : (a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
                decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate)) <;>
                simp [hf, ha2, Wertung.ofBool, Wertung.oder, wenn]
            · exact absurd ha2 ha'
  have hob : l.offeneBeziehungsHindernisse = [] := by
    unfold Lage.offeneBeziehungsHindernisse
    have hb1 : (if l.wahlkind.minderjaehrig l.stichtag
        then wenn (l.wohlUndBeziehung == .offen) .wohlOderBeziehungFehlt
        else wenn (l.engesVerhaeltnisNachgewiesen == .offen) .keinNachweisEngesVerhaeltnis) = [] := by
      cases l.wahlkind.minderjaehrig l.stichtag
      · cases h1 : l.engesVerhaeltnisNachgewiesen <;> simp_all [wenn]
      · cases h1 : l.wohlUndBeziehung <;> simp_all [wenn]
    have hb2 : wenn (l.anliegenLeiblichenKindes == .offen) .anliegenLeiblichesKind = [] := by
      cases h1 : l.anliegenLeiblichenKindes <;> simp_all [wenn]
    simp [hb1, hb2]
  have ho : l.offeneHindernisse = [] := by simp [Lage.offeneHindernisse, hoe, hob]
  refine ⟨ho, ?_⟩
  unfold Lage.bewilligbar
  rw [ho]
  cases l.hindernisse.isEmpty <;> rfl

/-- Hilfsfunktion zur konstruktiven Verfeinerung einer `Lage` für den Exaktheitssatz. -/
private def Lage.verfeinere (l : Lage) (pos : Bool) : Lage :=
  let wPos : Wertung := if pos then .ja else .nein
  let wNeg : Wertung := if pos then .nein else .ja
  let ehe' : Ehe := match l.antrag.ehe with
    | .ledig => .ledig
    | .verheiratet a => .verheiratet { a with aehnlicheGruende := entscheideWertung a.aehnlicheGruende wPos }
  { l with
    antrag := { l.antrag with ehe := ehe' }
    zustimmungen := l.zustimmungen.map (fun z =>
      { z with weigerungGerechtfertigt := entscheideWertung z.weigerungGerechtfertigt wNeg })
    wohlUndBeziehung := entscheideWertung l.wohlUndBeziehung wPos
    engesVerhaeltnisNachgewiesen := entscheideWertung l.engesVerhaeltnisNachgewiesen wPos
    anliegenLeiblichenKindes := entscheideWertung l.anliegenLeiblichenKindes wNeg }

private theorem zustimmungenVerfeinert_map (zs : List Zustimmungsberechtigter) (w : Wertung) :
    zustimmungenVerfeinert zs (zs.map (fun z =>
      { z with weigerungGerechtfertigt := entscheideWertung z.weigerungGerechtfertigt w })) := by
  induction zs with
  | nil => trivial
  | cons z rest ih =>
      exact ⟨⟨rfl, rfl, rfl, rfl, rfl, entscheideWertung_verfeinert _ _, rfl⟩, ih⟩

private theorem Lage.verfeinere_verfeinert (l : Lage) (pos : Bool) :
    l.Verfeinert (l.verfeinere pos) := by
  refine ⟨⟨rfl, rfl, rfl, ?_⟩, rfl, rfl, zustimmungenVerfeinert_map _ _,
    entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩
  unfold Lage.verfeinere
  cases l.antrag.ehe with
  | ledig => trivial
  | verheiratet a => exact ⟨rfl, rfl, rfl, rfl, entscheideWertung_verfeinert _ _⟩

private theorem Lage.verfeinere_entschieden (l : Lage) (pos : Bool) :
    (l.verfeinere pos).entschieden := by
  have hwPos : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  have hwNeg : (if pos then Wertung.nein else Wertung.ja) ≠ .offen := by cases pos <;> decide
  refine ⟨?_, ?_, entscheideWertung_ne_offen _ _ hwPos,
    entscheideWertung_ne_offen _ _ hwPos, entscheideWertung_ne_offen _ _ hwNeg⟩
  · unfold Lage.verfeinere Antrag.entschieden
    cases l.antrag.ehe with
    | ledig => trivial
    | verheiratet a => exact entscheideWertung_ne_offen _ _ hwPos
  · intro z hz
    simp only [Lage.verfeinere, List.mem_map] at hz
    rcases hz with ⟨z0, _, rfl⟩
    exact entscheideWertung_ne_offen _ _ hwNeg

private theorem Lage.eheOk_verfeinere_ja (l : Lage) :
    (l.verfeinere true).antrag.eheOk = entscheideWertung l.antrag.eheOk .ja := by
  unfold Lage.verfeinere Antrag.eheOk
  cases l.antrag.zweiter with
  | some _ => exact (entscheideWertung_ofBool _ _).symm
  | none =>
      cases l.antrag.ehe with
      | ledig => rfl
      | verheiratet a =>
          unfold Ausnahme.vorliegt
          simp only [↓reduceIte]
          rw [entscheideWertung_oder_ja, entscheideWertung_ofBool]

private theorem Lage.eheOk_verfeinere_nein (l : Lage) :
    (l.verfeinere false).antrag.eheOk = entscheideWertung l.antrag.eheOk .nein := by
  unfold Lage.verfeinere Antrag.eheOk
  cases l.antrag.zweiter with
  | some _ => exact (entscheideWertung_ofBool _ _).symm
  | none =>
      cases l.antrag.ehe with
      | ledig => rfl
      | verheiratet a =>
          unfold Ausnahme.vorliegt
          simp only [Bool.false_eq_true, ↓reduceIte]
          rw [entscheideWertung_oder_nein, entscheideWertung_ofBool]

private theorem Lage.bewilligbar_verfeinere_ja (l : Lage) :
    (l.verfeinere true).bewilligbar = entscheideWertung l.bewilligbar .ja := by
  have hz : (l.verfeinere true).zustimmungsHindernisse = l.zustimmungsHindernisse :=
    zustimmungsHindernisse_invariant (l.verfeinere_verfeinert true).2.2.2.1
  rw [Lage.bewilligbar_eq_kleene (l.verfeinere true), Lage.bewilligbar_eq_kleene l,
      hz, Lage.eheOk_verfeinere_ja]
  have h1 : (l.verfeinere true).antrag.erster = l.antrag.erster := rfl
  have h2 : (l.verfeinere true).antrag.zweiter = l.antrag.zweiter := rfl
  have h3 : (l.verfeinere true).wahlkind = l.wahlkind := rfl
  have h4 : (l.verfeinere true).stichtag = l.stichtag := rfl
  have h5 : (l.verfeinere true).wohlUndBeziehung = entscheideWertung l.wohlUndBeziehung .ja := rfl
  have h6 : (l.verfeinere true).engesVerhaeltnisNachgewiesen =
      entscheideWertung l.engesVerhaeltnisNachgewiesen .ja := rfl
  have h7 : (l.verfeinere true).anliegenLeiblichenKindes =
      entscheideWertung l.anliegenLeiblichenKindes .nein := rfl
  rw [h1, h2, h3, h4, h5, h6, h7]
  rw [entscheideWertung_und_ja, entscheideWertung_ofBool,
      entscheideWertung_und_ja, entscheideWertung_und_ja, entscheideWertung_nicht_ja]
  cases l.wahlkind.minderjaehrig l.stichtag <;> rfl

private theorem Lage.bewilligbar_verfeinere_nein (l : Lage) :
    (l.verfeinere false).bewilligbar = entscheideWertung l.bewilligbar .nein := by
  have hz : (l.verfeinere false).zustimmungsHindernisse = l.zustimmungsHindernisse :=
    zustimmungsHindernisse_invariant (l.verfeinere_verfeinert false).2.2.2.1
  rw [Lage.bewilligbar_eq_kleene (l.verfeinere false), Lage.bewilligbar_eq_kleene l,
      hz, Lage.eheOk_verfeinere_nein]
  have h1 : (l.verfeinere false).antrag.erster = l.antrag.erster := rfl
  have h2 : (l.verfeinere false).antrag.zweiter = l.antrag.zweiter := rfl
  have h3 : (l.verfeinere false).wahlkind = l.wahlkind := rfl
  have h4 : (l.verfeinere false).stichtag = l.stichtag := rfl
  have h5 : (l.verfeinere false).wohlUndBeziehung = entscheideWertung l.wohlUndBeziehung .nein := rfl
  have h6 : (l.verfeinere false).engesVerhaeltnisNachgewiesen =
      entscheideWertung l.engesVerhaeltnisNachgewiesen .nein := rfl
  have h7 : (l.verfeinere false).anliegenLeiblichenKindes =
      entscheideWertung l.anliegenLeiblichenKindes .ja := rfl
  rw [h1, h2, h3, h4, h5, h6, h7]
  rw [entscheideWertung_und_nein, entscheideWertung_ofBool,
      entscheideWertung_und_nein, entscheideWertung_und_nein, entscheideWertung_nicht_nein]
  cases l.wahlkind.minderjaehrig l.stichtag <;> rfl

/-- **Satz (Exaktheit, `Lage.bewilligbar`, AP 177):** Liefert `Lage.bewilligbar` `Wertung.offen`, so
    existieren zwei vollständig entschiedene Verfeinerungen `l1` und `l2` mit `l1.bewilligbar = Wertung.ja`
    und `l2.bewilligbar = Wertung.nein` (kein überflüssiges `offen`). -/
theorem Lage.bewilligbar_exakt (l : Lage) (ho : l.bewilligbar = .offen) :
    ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      l1.bewilligbar = .ja ∧ l2.bewilligbar = .nein :=
  ⟨l.verfeinere true, l.verfeinere false,
   l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
   l.verfeinere_entschieden true, l.verfeinere_entschieden false,
   by rw [Lage.bewilligbar_verfeinere_ja, ho]; rfl,
   by rw [Lage.bewilligbar_verfeinere_nein, ho]; rfl⟩

/-! ## Sätze -/

/-- § 193 Abs 1: Wer am Stichtag das 25. Lebensjahr noch nicht vollendet hat, kann nicht
    bewilligt angenommen haben: `unter25` ist ein Hindernis, die Lage ist feststehend nicht bewilligbar
    (`Wertung.nein`), auch wenn Wertungsfelder offen sind. -/
theorem unter_25_nie_bewilligbar (l : Lage) (h : l.antrag.erster.mindestalter l.stichtag = false) :
    Hindernis.unter25 ∈ l.hindernisse ∧ l.bewilligbar = .nein := by
  have hm : Hindernis.unter25 ∈ l.hindernisse := by
    simp [Lage.hindernisse, Annehmender.hindernisse, wenn, h]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- § 193 Abs 2: Ist der Annehmende nicht strikt früher geboren als das Wahlkind, ist die Lage feststehend
    nicht bewilligbar (`Wertung.nein`), auch nicht mit 25 oder mehr Jahren und auch bei offenen Wertungen. -/
theorem nicht_aelter_nie_bewilligbar (l : Lage)
    (h : l.antrag.erster.aelterAls l.wahlkind.geburt = false) :
    Hindernis.nichtAelterAlsWahlkind ∈ l.hindernisse ∧ l.bewilligbar = .nein := by
  have hm : Hindernis.nichtAelterAlsWahlkind ∈ l.hindernisse := by
    simp [Lage.hindernisse, Annehmender.hindernisse, wenn, h]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- Ein späterer Stichtag macht nie jünger: Wer am Stichtag `s1` das 25. Lebensjahr vollendet hat, hat
    es auch an jedem späteren Stichtag `s2` (`s1 ≤ s2`, kalendarisch). -/
theorem spaeter_nie_zu_jung (a : Annehmender) (s1 s2 : Datum) (h12 : Datum.le s1 s2 = true)
    (h : a.mindestalter s1 = true) : a.mindestalter s2 = true := by
  simp only [Annehmender.mindestalter, Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h h12 ⊢
  omega

/-- § 191 Abs 2: Ein verheirateter Annehmender, der allein annimmt, ohne dass eine der Ausnahmen
    vorliegt (`Ausnahme.vorliegt = Wertung.nein`), ist feststehend nicht bewilligbar (`Wertung.nein`),
    auch bei offenen sonstigen Wertungen. -/
theorem einzelner_ehegatte_braucht_ausnahme (l : Lage) (hz : l.antrag.zweiter = none)
    (a : Ausnahme) (he : l.antrag.ehe = .verheiratet a) (hv : a.vorliegt = .nein) :
    Hindernis.ehegatteAllein ∈ l.hindernisse ∧ l.bewilligbar = .nein := by
  have hm : Hindernis.ehegatteAllein ∈ l.hindernisse := by
    simp [Lage.hindernisse, Antrag.eheHindernisse, hz, he, hv, wenn]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- § 195 Abs 3: Verweigert ein Elternteil (oder eine andere Person aus Abs 1 Z 1 bis 3 und 5) die
    Zustimmung ohne gerechtfertigten Grund (`weigerungGerechtfertigt = Wertung.nein`) und ist nichts
    anderes eingetreten, ist die Zustimmung ersetzbar. -/
theorem verweigerung_ohne_grund_ersetzbar (z : Zustimmungsberechtigter) (hart : z.art.ersetzbar = true)
    (hz : z.zugestimmt = false) (hv : z.vertragAlsVertreterGeschlossen = false)
    (hae : (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig) = false)
    (hau : (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate)) = false)
    (hg : z.weigerungGerechtfertigt = .nein) (he : z.gerichtlichErsetzt = false) :
    z.stand = .ersetzbar := by
  simp [Zustimmungsberechtigter.stand, hart, hz, hv, hae, hau, hg, he]

/-- Das nicht entscheidungsfähige volljährige Wahlkind (Z 4) steht nicht in § 195 Abs 3: Fehlt seine
    Zustimmung (und entfällt das Recht nicht nach Abs 2), ist sie nicht ersetzbar (auch bei offenem
    `weigerungGerechtfertigt`). -/
theorem volljaehriges_wahlkind_nicht_ersetzbar (z : Zustimmungsberechtigter)
    (hart : z.art = .wahlkindVolljaehrig) (hz : z.zugestimmt = false)
    (hv : z.vertragAlsVertreterGeschlossen = false) (hae : z.aeusserungDauerhaftUnfaehig = false) :
    z.stand = .fehlt := by
  simp [Zustimmungsberechtigter.stand, hart, hz, hv, hae, ZArt.aeusserungRelevant,
    ZArt.aufenthaltRelevant, ZArt.ersetzbar]

/-- Hat die zustimmungsberechtigte Person den Annahmevertrag als gesetzlicher Vertreter des
    Wahlkindes geschlossen, so entfällt ihr Zustimmungsrecht (§ 195 Abs 2), wenn sie nicht ohnehin
    zugestimmt hat. -/
theorem vertrag_als_vertreter_entfaellt (z : Zustimmungsberechtigter)
    (hv : z.vertragAlsVertreterGeschlossen = true) :
    z.stand = .erteilt ∨ z.stand = .entfallen := by
  unfold Zustimmungsberechtigter.stand
  by_cases hz : z.zugestimmt = true <;> simp [hz, hv]

/-- Das Zustimmungsrecht entfällt auch, wenn der Aufenthalt der Person seit mindestens sechs Monaten
    unbekannt ist (Z 1 bis 3) und sie nicht zugestimmt hat. -/
theorem aufenthalt_unbekannt_entfaellt (z : Zustimmungsberechtigter) (hz : z.zugestimmt = false)
    (hv : z.vertragAlsVertreterGeschlossen = false) (hae : z.aeusserungDauerhaftUnfaehig = false)
    (hart : z.art.aufenthaltRelevant = true) (hm : 6 ≤ z.aufenthaltUnbekanntMonate) :
    z.stand = .entfallen := by
  simp [Zustimmungsberechtigter.stand, hz, hv, hae, hart, hm]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Tag des Vertrags in den Beispielen. -/
def heute : Datum := ⟨2026, 12, 5⟩

/-- Ein Annehmender, geboren 1990 (36 Jahre). -/
def stefan : Annehmender := { geburt := ⟨1990, 3, 12⟩ }

/-- Ein Wahlkind, geboren 2014 (12 Jahre, unmündig). -/
def jonas : Wahlkind := { geburt := ⟨2014, 6, 1⟩ }

/-- Eine vollständige, bewilligbare Lage: Stiefkindadoption, alle Zustimmungen erteilt oder
    entfallen. **Wertungsannahmen:** `wohlUndBeziehung := Wertung.ja`, `anliegenLeiblichenKindes := Wertung.nein`
    (`engesVerhaeltnisNachgewiesen` bleibt `Wertung.offen`, weil das Wahlkind minderjährig ist;
    `Ausnahme.aehnlicheGruende` bleibt `Wertung.offen`, weil `leiblichesKindDesAnderen := true` genügt). -/
def lageOk : Lage :=
  { antrag := { erster := stefan, ehe := .verheiratet { leiblichesKindDesAnderen := true } }
    wahlkind := jonas
    stichtag := heute
    zustimmungen :=
      [ { art := .eltern, vertragAlsVertreterGeschlossen := true },  -- Mutter schließt als Vertreterin
        { art := .eltern, zugestimmt := true },                       -- leiblicher Vater
        { art := .gesetzlicherVertreter, vertragAlsVertreterGeschlossen := true } ]
    wohlUndBeziehung := .ja
    anliegenLeiblichenKindes := .nein }

example : lageOk.bewilligbar = .ja := by decide
example : lageOk.hindernisse = [] := by decide
example : lageOk.offeneHindernisse = [] := by decide

/-- Offene Wertung (AP 177): Bleibt `wohlUndBeziehung` oder `anliegenLeiblichenKindes` offen, ist die
    Lage nicht feststehend bewilligbar, sondern `Wertung.offen` (mit dem jeweiligen Punkt in
    `offeneHindernisse` und leerem `hindernisse`). -/
example : ({ lageOk with wohlUndBeziehung := .offen } : Lage).hindernisse = [] ∧
    ({ lageOk with wohlUndBeziehung := .offen } : Lage).offeneHindernisse = [.wohlOderBeziehungFehlt] ∧
    ({ lageOk with wohlUndBeziehung := .offen } : Lage).bewilligbar = .offen ∧
    ({ lageOk with anliegenLeiblichenKindes := .offen } : Lage).bewilligbar = .offen := by decide

/-- Feststehendes Hindernis schlägt offene Wertungen (AP 177): Unter 25 bleibt `Wertung.nein`, auch wenn
    alle Wertungen offen sind. -/
example : ({ antrag := { erster := { geburt := ⟨2010, 1, 1⟩ } }, wahlkind := jonas, stichtag := heute } : Lage).bewilligbar
    = .nein := by decide

/-- Der leibliche Vater verweigert: Bei offener Rechtfertigung ist der Stand `ersetzbarkeitOffen`,
    mit `weigerungGerechtfertigt := Wertung.nein` `ersetzbar`, mit `Wertung.ja` `fehlt`; in allen drei
    Fällen fehlt die Zustimmung feststehend als Hindernis. -/
example : ({ lageOk with
    zustimmungen := [ { art := .eltern, vertragAlsVertreterGeschlossen := true },
                      { art := .eltern } ] } : Lage).hindernisse = [.zustimmungFehlt .eltern] := by decide

example : ({ art := .eltern } : Zustimmungsberechtigter).stand = .ersetzbarkeitOffen := by decide
example : ({ art := .eltern, weigerungGerechtfertigt := .nein } : Zustimmungsberechtigter).stand = .ersetzbar := by
  decide
example : ({ art := .eltern, weigerungGerechtfertigt := .ja } : Zustimmungsberechtigter).stand = .fehlt := by
  decide
example : ({ art := .eltern, gerichtlichErsetzt := true } : Zustimmungsberechtigter).stand = .ersetzt := by
  decide
example : ({ art := .eltern, aufenthaltUnbekanntMonate := 7 } : Zustimmungsberechtigter).stand = .entfallen := by
  decide
example : ({ art := .wahlkindVolljaehrig } : Zustimmungsberechtigter).stand = .fehlt := by decide
example : ({ art := .eltern, zugestimmt := true } : Zustimmungsberechtigter).stand = .erteilt := by decide

/-- Alter: Mit 24 Jahren und 364 Tagen noch zu jung, am 25. Geburtstag nicht mehr. -/
example : (Annehmender.mindestalter { geburt := ⟨2001, 12, 6⟩ } heute) = false := by decide
example : (Annehmender.mindestalter { geburt := ⟨2001, 12, 5⟩ } heute) = true := by decide

/-- § 193 Abs 2: Geburtsgleich ist nicht älter. -/
example : (Annehmender.aelterAls { geburt := ⟨1990, 3, 12⟩ } ⟨1990, 3, 12⟩) = false := by decide
example : (Annehmender.aelterAls { geburt := ⟨1990, 3, 11⟩ } ⟨1990, 3, 12⟩) = true := by decide

/-- Ehe: allein, mit offenen ähnlichen Gründen (`offen`), mit verneinten ähnlichen Gründen (`nein`), und
    mit einer Tatsachenausnahme (`ja`, auch bei offenen ähnlichen Gründen). -/
example : (Ausnahme.vorliegt {}) = .offen := by decide
example : (Ausnahme.vorliegt { aehnlicheGruende := .nein }) = .nein := by decide
example : (Ausnahme.vorliegt { aufenthaltUnbekanntMonate := 12 }) = .ja := by decide
example : (Ausnahme.vorliegt { aufenthaltUnbekanntMonate := 11, aehnlicheGruende := .nein }) = .nein := by decide
example : (Ausnahme.vorliegt { aufenthaltUnbekanntMonate := 11 }) = .offen := by decide
example : (Ausnahme.vorliegt { gemeinschaftAufgegebenMonate := 36 }) = .ja := by decide
example : (Ausnahme.vorliegt { anderer_nicht_imstande := true }) = .ja := by decide

example : ({ lageOk with antrag := { erster := stefan, ehe := .verheiratet { aehnlicheGruende := .nein } } } : Lage).hindernisse =
    [.ehegatteAllein] := by decide
example : ({ lageOk with antrag := { erster := stefan, ehe := .verheiratet {} } } : Lage).bewilligbar =
    .offen := by decide

/-- Unter 25 und nicht älter als das Wahlkind. -/
example : ({ lageOk with antrag := { erster := { geburt := ⟨2014, 6, 1⟩ } } } : Lage).hindernisse =
    [.unter25, .nichtAelterAlsWahlkind] := by decide

/-- Zwei Annehmende ohne jede Paarbeziehung (Lesart: Hindernis). -/
def lageUnverheiratetZu2 : Lage :=
  { lageOk with antrag := { erster := stefan, zweiter := some stefan, beziehung := .keine } }

example : lageUnverheiratetZu2.hindernisse = [.mehrereOhnePaarbeziehung] := by decide

/-- Lebensgefährten, eingetragene Partner und Ehegatten nehmen gemeinsam an: kein Hindernis aus
    § 191 Abs 2 (VfGH G247/2021, Pkt 2.5.4 und 2.6; G119-120/2014). -/
def lageLebensgefaehrten : Lage :=
  { lageOk with antrag := { erster := stefan, zweiter := some stefan, beziehung := .lebensgefaehrten } }

example : lageLebensgefaehrten.hindernisse = [] := by decide
example : ({ lageLebensgefaehrten with antrag := { lageLebensgefaehrten.antrag with beziehung := .eingetragenePartner } } : Lage).hindernisse = [] := by decide
example : ({ lageLebensgefaehrten with antrag := { lageLebensgefaehrten.antrag with beziehung := .verheiratet } } : Lage).hindernisse = [] := by decide

/-- Wer schließt den Vertrag: das Kind mit 12 nicht, mit 15 schon (Vermutung bei Mündigen). -/
example : jonas.schliesst heute = .gesetzlicherVertreter := by decide
example : ({ geburt := ⟨2011, 6, 1⟩ } : Wahlkind).schliesst heute = .wahlkindSelbst := by decide
example : ({ geburt := ⟨2011, 6, 1⟩, entscheidungsfaehigFestgestellt := some false } : Wahlkind).schliesst heute =
    .gesetzlicherVertreter := by decide
example : ({ geburt := ⟨1990, 6, 1⟩ } : Wahlkind).schliesst heute = .wahlkindSelbst := by decide

/-- Einwilligung des Vertreters (alle vier Ausgänge). -/
example : einwilligungVertreter true .offen = .erteilt ∧ einwilligungVertreter false .nein = .ersetzbar ∧
    einwilligungVertreter false .ja = .verweigertGerechtfertigt ∧
    einwilligungVertreter false .offen = .ersetzbarkeitOffen := by decide

/-- Anhörung: Beim 12-Jährigen das Kind selbst, beim Volljährigen die Eltern; Wertungen dreiwertig. -/
example : anhoerungsArten jonas heute =
    [.wahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] := by decide
example : anhoerungsArten ({ geburt := ⟨1990, 6, 1⟩ } : Wahlkind) heute =
    [.elternVolljaehrigesWahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] := by decide
example : ({ art := .wahlkind } : Anhoerung).recht = .offen := by decide
example : ({ art := .wahlkind, wohlGefaehrdet := .nein } : Anhoerung).recht = .ja := by decide
example : ({ art := .wahlkind, wohlGefaehrdet := .ja } : Anhoerung).recht = .nein := by decide
example : ({ art := .wahlkind, aeusserungUnfaehig := true } : Anhoerung).recht = .nein := by decide
example : ({ art := .jugendhilfetraeger } : Anhoerung).recht = .offen := by decide
example : ({ art := .jugendhilfetraeger, unverhaeltnismaessigeSchwierigkeiten := .nein } : Anhoerung).recht = .ja := by decide
example : ({ art := .jugendhilfetraeger, unverhaeltnismaessigeSchwierigkeiten := .ja } : Anhoerung).recht = .nein := by
  decide
example : ({ art := .jugendhilfetraeger, vertragAlsVertreterGeschlossen := true } : Anhoerung).recht = .nein := by
  decide

/-- Volljähriges Wahlkind ohne festgestellten Nachweis des engen Verhältnisses (`engesVerhaeltnisNachgewiesen := Wertung.offen`
    aus `lageOk`; mit `.nein` feststehendes Hindernis, mit `.ja` bewilligbar). -/
def lageErwachsen : Lage :=
  { lageOk with wahlkind := { geburt := ⟨1990, 6, 1⟩ }, antrag := { erster := { geburt := ⟨1960, 1, 1⟩ } }, zustimmungen := [] }

example : lageErwachsen.bewilligbar = .offen ∧ lageErwachsen.offeneHindernisse = [.keinNachweisEngesVerhaeltnis] := by
  decide
example : ({ lageErwachsen with engesVerhaeltnisNachgewiesen := .nein } : Lage).hindernisse =
    [.keinNachweisEngesVerhaeltnis] := by decide
example : ({ lageErwachsen with engesVerhaeltnisNachgewiesen := .ja } : Lage).bewilligbar = .ja := by decide

/-- Anliegen eines leiblichen Kindes. -/
example : ({ lageOk with anliegenLeiblichenKindes := .ja } : Lage).hindernisse = [.anliegenLeiblichesKind] := by
  decide

end AustrianLawLean.ABGB.Adoption
