import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AussStrG.Vertretung

/-!
# Wirkungskreis der Notare (§§ 1, 1a, 2, 4, 5, 5a NO)

Wofür ist der Notar zuständig, wann sind seine Urkunden öffentliche Urkunden, wen darf er wo vertreten, und was muss er bei einer Privaturkunde tun?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 1 (`NOR40132265`), § 1a (`NOR40182066`), § 2 (`NOR40015650`), § 4 (`NOR40015653`), § 5 (`NOR40156003`), § 5a (`NOR40094839`).

Zitate:
* **§ 1 NO** (`NOR40132265`):
  * § 1 Abs 1: „Notarinnen und Notare werden vom Staat bestellt und in ihr öffentliches Amt eingeführt, damit sie nach Maßgabe dieses Gesetzes öffentliche Urkunden über Rechtserklärungen, Rechtsgeschäfte und rechtserhebliche Tatsachen aufnehmen und ausfertigen und zur Entlastung der Gerichte die von den Parteien anvertrauten Urkunden verwahren und Gelder und Wertpapiere zur Ausfolgung an Dritte oder zum Erlag bei Behörden übernehmen.“
  * § 1 Abs 2: „Den Notarinnen und Notaren obliegt die Durchführung von Amtshandlungen als Gerichtskommissäre nach besonderen gesetzlichen Vorschriften.“
  * § 1 Abs 3: „Unbeschadet des Art. 51 des Vertrags über die Arbeitsweise der Europäischen Union besorgen Notarinnen und Notare, die auf Grund gesetzlicher Bestimmungen öffentlich-rechtliche Tätigkeiten ausüben, öffentliche Aufgaben.“
  * § 1 Abs 4 Satz 1: „Soweit in diesem Bundesgesetz in der Folge auf natürliche Personen bezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 1 Abs 4 Satz 2: „Bei der Anwendung der Bezeichnung auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 1a NO** (`NOR40182066`):
  * § 1a: „Sämtliche bei den Amtsgeschäften nach § 1 entsprechend den Bestimmungen dieses Bundesgesetzes von dem Notar oder vor dem Notar gesetzten oder bekräftigten elektronischen Signaturen entfalten auch die Rechtswirkungen der Schriftlichkeit im Sinne des § 886 ABGB; § 4 Abs. 2 SVG ist insoweit nicht anzuwenden.“
* **§ 2 NO** (`NOR40015650`):
  * § 2: „Die von Notaren aufgenommenen Notariatsurkunden (Notariatsacte, Notariatsprotokolle und notarielle Beurkundungen), sowie die nach diesem Gesetze ertheilten Ausfertigungen sind, wenn bei der Aufnahme und Ausfertigung alle als wesentlich vorgeschriebenen Förmlichkeiten beobachtet worden sind, öffentliche Urkunden.“
* **§ 4 NO** (`NOR40015653`):
  * § 4 Abs 1: „Wenn die Executionskraft eines Notariatsactes im Civilrechtswege bestritten werden will, ist die Klage bei dem nach den Proceßgesetzen zuständigen Gerichte zu erheben.“
  * § 4 Abs 2: „Die vorläufige Einstellung der Execution ist aus Anlaß der Erhebung einer solchen Klage auf Begehren des Klägers zu verfügen, wenn durch gerichtlichen Augenschein oder durch vollbeweisende Urkunden dargethan ist, daß der Notariatsact mit Verletzung solcher Vorschriften aufgenommen oder ausgefertigt wurde, von deren Beobachtung die Kraft des Actes als einer öffentlichen Urkunde oder die Executionsfähigkeit desselben in diesem Gesetze abhängig gemacht ist.“
* **§ 5 NO** (`NOR40156003`):
  * § 5 Abs 1 Satz 1: „Neben den Befugnissen nach § 1 steht den Notaren auch das Recht zu, Privaturkunden zu verfassen, Parteien außerbehördlich, vor Verwaltungsbehörden und Verwaltungsgerichten und – soweit nicht ausschließlich die Vertretung durch einen Rechtsanwalt vorgesehen ist – auch in Verfahren außer Streitsachen und Exekutionsverfahren vor Gericht zu vertreten.“
  * § 5 Abs 1 Satz 2: „Der Notar ist berechtigt, Parteien im Strafverfahren vor Verwaltungsbehörden, Finanzstrafbehörden und vor Gerichten wegen Straftaten, bei denen dem Bezirksgericht gemäß § 30 Abs. 1 StPO das Hauptverfahren obliegt, zu verteidigen.“
  * § 5 Abs 2: „Haben am Amtssitz des Notars nicht wenigstens zwei Rechtsanwälte ihren Kanzleisitz, so ist der Notar, auch wenn Anwaltspflicht besteht, berechtigt, Parteien in Zivilprozessen und in Rechtsangelegenheiten außer Streitsachen vor den Bezirksgerichten zu vertreten, von denen er auf Grund der Verteilungsordnung nach § 4 des Bundesgesetzes über die Tätigkeit der Notare als Beauftragte des Gerichtes (Gerichtskommissäre) im Verfahren außer Streitsachen, BGBl. Nr. 343/1970, als Gerichtskommissär herangezogen wird.“
  * § 5 Abs 3: „Die Notare haben alle Geschäfte mit Redlichkeit, Genauigkeit und Fleiß nach den bestehenden Rechtsvorschriften zu versehen und jede Mitwirkung zu verbotenen, verdächtigen oder zum Scheine vorgegebenen Geschäften zu versagen.“
  * § 5 Abs 4: „Alle Eingaben, welche die Notare verfassen, müssen von ihnen unterzeichnet sein.“
  * § 5 Abs 4a: „Vor allen Gerichten und Verwaltungsbehörden ersetzt die Berufung auf die Bevollmächtigung deren urkundlichen Nachweis.“
  * § 5 Abs 4b Satz 1: „Wird ein Notar als Mediator tätig, so hat er auch dabei die ihn als Notar treffenden Berufspflichten einzuhalten.“
  * § 5 Abs 4b Satz 2: „Besondere Regelungen für Mediatoren nach anderen Rechtsvorschriften werden dadurch nicht berührt.“
  * § 5 Abs 5: „Auch bei Besorgung dieser Geschäfte unterstehen die Notare der Aufsicht und Disziplinargewalt der im X. Hauptstück bezeichneten Behörden nach den dort angeführten Vorschriften.“
* **§ 5a NO** (`NOR40094839`):
  * § 5a Satz 1: „Sieht das Gesetz vor, dass eine Privaturkunde vor einem Notar zu errichten ist, ohne ein Beglaubigungserfordernis zu verlangen, so hat der Notar die Identität der Partei an Hand eines amtlichen Lichtbildausweises zu überprüfen, die Partei umfassend über die mögliche Gestaltung der Urkunde und deren Rechtswirkungen zu belehren und sich zu vergewissern, dass die Partei die Tragweite und die Auswirkungen ihrer rechtsgeschäftlichen Verfügung verstanden hat.“
  * § 5a Satz 2: „Zum Nachweis der Erfüllung dieser Pflicht ist die Urkunde auch vom Notar unter Hinweis auf diese Gesetzesstelle zu unterfertigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz: § 1 (4 Treffer), § 1a (0), § 2 (2), § 4 (2), § 5 (35, alle geholt), § 5a (0). VwGH: § 1 (5 Treffer), § 5 (6); VfGH: § 1 (0), § 5 (1); BVwG: § 1 (1, nicht einschlägig: Gehaltsrecht), § 5 (0). Von den Treffern zu § 5 sind die unten genannten eingeordnet. Die übrigen betreffen vor allem die Haftung des Notars bei Vertragsverfassung und Treuhand (§§ 1299, 1300 ABGB), daneben weitere Fälle zu Abs 3 (etwa RS0071103) und zu den Kosten von Eingaben nach Abs 4 (RS0071108, RS0045799); sie sind nicht modelliert.

* § 1, OGH **RS0040707** (`ECLI:AT:OGH0002:1959:RS0040707`, Ds1/59): »Der öffentliche Notar ist zu einer Beweissicherung im Sinne der §§ 384 ff ZPO nicht zuständig.« Einordnung: Entscheidung von 1959; in `taetigkeit1` berücksichtigt.
* § 1, VwGH 97/19/1666 (`ECLI:AT:VWGH:2000:1997191666.X04`): Tätigkeiten nach § 1 Abs 1 und 2 sind Ausübung öffentlicher Gewalt; Einordnung: nicht modelliert (Unionsrecht).
* § 1, OGH **RS0099171** (`ECLI:AT:OGH0002:1985:RS0099171`, 7Ob631/85): Kaufvertrag im Zuge der Verlassenschaftsabhandlung als Privaturkunde, nicht als Gerichtskommissär; Einordnung: nicht modelliert (Gerichtskommissärsgesetz).
* § 1, OGH **RS0130152** (`ECLI:AT:OGH0002:2015:RS0130152`): Vorlagefragen zum Beglaubigungsvorbehalt; Einordnung: Vorabentscheidungsersuchen, keine Rechtsregel.
* § 1, OGH **RS0045070** (`ECLI:AT:OGH0002:1970:RS0045070`): Hinterlegung eines Schiedsspruchs beim Notar ist öffentlich-rechtlicher Natur; Einordnung: nicht modelliert.
* § 2, OGH **RS0040482** (`ECLI:AT:OGH0002:1974:RS0040482`, zuletzt 6Ob232/24x, 2026-01-28): »Die auf eine Privaturkunde gesetzte notarielle Beurkundung der Unterschrift ist eine öffentliche Urkunde. Dagegen ist der Beweis der Unrichtigkeit des bezeugten Vorganges zulässig.« Einordnung: § 2 nennt die notarielle Beurkundung; der Gegenbeweis ist nicht modelliert.
* § 2, OGH **RS0040449** (`ECLI:AT:OGH0002:1979:RS0040449`, 5Ob8/79): »es gehört aber nicht zu den Amtsbefugnissen eines öffentlichen Notars, in einem Notariatsakt das Verwandtschaftsverhältnis zwischen den Vertragsparteien zu beurkunden.« Einordnung: Eingabe `innerhalbAmtsbefugnis` in `urkundeNachRsp2` (Lesart zu 1979, § 292 ZPO, § 33 GBG).
* § 4, OGH **RS0000895** (`ECLI:AT:OGH0002:1925:RS0000895`, zuletzt 3Ob53/06z, 2006): Klage auf Unzulässigkeit der Exekution wegen materieller Ungültigkeit; Einordnung: nicht modelliert (Klagsart).
* § 4, OGH **RS0035208** (`ECLI:AT:OGH0002:1926:RS0035208`): Zuständigkeit nach Art XVII EGEO nur für Klagen über die Exekutionskraft; Einordnung: nicht modelliert.
* § 5 Abs 3, OGH **RS0071096** (`ECLI:AT:OGH0002:1987:RS0071096`, 1Ob45/86): »Der bloße Verdacht der Gläubigerbenachteiligung reicht nicht aus, um das Geschäft als bedenklich anzusehen; eine Nachforschungspflicht des Notars in dieser Richtung besteht nicht.« Einordnung: bei der Wertung `verdaechtig` in `mitwirkungVersagen5` zu beachten.
* § 5 Abs 3, OGH **RS0029145** (`ECLI:AT:OGH0002:1974:RS0029145`, Ds1/74): »Zum Unterschied zwischen Scheingeschäft und Umgehungsgeschäft.« Einordnung: bei der Wertung `zumSchein` in `mitwirkungVersagen5` zu beachten; die Abgrenzung selbst ist nicht modelliert.
* § 5, OGH **RS0001919** (`ECLI:AT:OGH0002:1963:RS0001919`, 3Ob96/63): »Auch im Exekutionsverfahren ist ein Notar nicht befugt, namens der Parteien schriftliche Rekurse zu fertigen.« Einordnung: zu § 5 in alter Fassung (1968), nicht übertragen; die geltende Fassung nennt die Exekutionsverfahren.
* § 5, OGH **RS0038775** (`ECLI:AT:OGH0002:1973:RS0038775`, 5Ob53/73; 3Ob233/97d): Ein Notar, der eine Privaturkunde verfasst, hat alle Parteien zu beraten; Einordnung: nicht modelliert. Ein Doppelvertretungsverbot für die Vertretung nach Abs 1 steht in § 5 nicht.
* § 5, VwGH 2001/16/0060 (`ECLI:AT:VWGH:2001:2001160060.X01`): Die Berufung auf die Vollmacht ersetzt den Nachweis, auch nach § 5 Abs 4a NO; Einordnung: `vollmachtNachweisNoetig5`.
* § 5, VfGH G94/78 (`ECLI:AT:VFGH:1979:G94.1979`): betrifft § 138 NO und die Selbstverwaltung; Einordnung: nicht modelliert.
* § 5, OGH **RS0026334** (`ECLI:AT:OGH0002:1961:RS0026334`): »Auf eine Tätigkeit des Notars im Rahmen des § 5 NO sind nicht die Bestimmungen des § 7 NO, sondern nur die der §§ 1299, 1300 ABGB anwendbar.« Einordnung: nicht modelliert.

## Spannungen

**Wortlautfragen:**
* § 5 Abs 1 Satz 1 stellt den Vorbehalt der Anwaltsvertretung im Satzbau zum letzten Glied (Verfahren außer Streitsachen und Exekutionsverfahren); für die Vertretung vor Verwaltungsbehörden und Verwaltungsgerichten nennt er ihn nicht (Lesart, so gerechnet).
* § 5 Abs 1 Satz 2 knüpft die Bezirksgerichtsschranke an die Straftaten vor Gerichten; die Verwaltungs- und Finanzstrafbehörden werden ohne Schranke genannt (Lesart, so gerechnet).

## Befunde

* **Amtshandlungen als Gerichtskommissär gehören zum Amt** (`no_gerichtskommissaer_amt`).
* **Zivilprozess nur unter den Voraussetzungen des Abs 2.** Abs 1 nennt Zivilprozesse nicht; Abs 2 öffnet sie dem Notar am Amtssitz mit weniger als zwei Rechtsanwälten vor den Bezirksgerichten, die ihn als Gerichtskommissär heranziehen. Ohne das gibt § 5 keine Befugnis (`nichtNach5`); was die ZPO erlaubt, ist hier nicht geprüft.
* **Abs 2 nennt Exekutionsverfahren nicht** (`no_abs2_nicht_exekution`).
* **Im Rekursverfahren mit Gegnerantrag nach § 6 Abs 1 AußStrG ist nur ein Rechtsanwalt befugt**, § 5 Abs 1 hilft dem Notar dann nicht (`no_rekurs_streitig_ohne_notar`, Anschluss an `AussStrG.Vertretung.vertreterBefugt6`).

## Annahmen

* Die Zahl der Rechtsanwälte am Amtssitz, die Heranziehung als Gerichtskommissär nach der Verteilungsordnung und die Zuständigkeit des Bezirksgerichts für die Straftat (§ 30 Abs 1 StPO) sind Eingaben.
* Die Funktionen gelten ab den Fassungen: § 1 ab 22. 11. 2011, § 1a ab 1. 7. 2016, § 2 und § 4 (seit 1871 bzw. 1. 8. 1989), § 5 ab 1. 1. 2014, § 5a ab 1. 1. 2008; davor `none`.

## Nicht modelliert

* Die Zurechnung von Haftung und Sorgfalt (§§ 1299, 1300 ABGB), die Beweiskraft öffentlicher Urkunden (§§ 292 ff ZPO) und die Verschwiegenheit (§ 37 NO, Paket 2).
* Die Verfassung von Privaturkunden ist als Befugnis (Abs 1 Satz 1 erster Fall) ohne Voraussetzung; sie ist in `befugnisVertretung5` nicht eigens geführt.
* Was der Gerichtskommissär im Einzelnen zu tun hat, steht in besonderen Gesetzen (Gerichtskommissärsgesetz); nicht modelliert.
* @nicht-modelliert p1/abs3: Feststellung, dass Notare öffentliche Aufgaben besorgen (unbeschadet Art. 51 AEUV); keine Rechenregel.
* @nicht-modelliert p1/abs4/satz1: Sprachregel zu männlichen Bezeichnungen.
* @nicht-modelliert p1/abs4/satz2: Sprachregel zur Anwendung auf bestimmte Personen.
* @nicht-modelliert p4/abs1: Zuständigkeit für die Klage nach den Prozessgesetzen; reiner Verweis.
* @nicht-modelliert p5/abs4b/satz1: Ordnet nur die Geltung der Berufspflichten auch als Mediator an.
* @nicht-modelliert p5/abs4b/satz2: Vorbehalt anderer Mediationsvorschriften.
* @nicht-modelliert p5/abs5: Verweis auf Aufsicht und Disziplinargewalt nach dem X. Hauptstück (späteres Paket).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 4, 5, 5a NO, OGH RS0040707 | `no_beweissicherung_nicht`, `no_zivilprozess_nur_abs2`, `no_rekurs_streitig_ohne_notar`, `no_wirkungskreis_stichtage`

namespace AustrianLawLean.NO.Wirkungskreis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Antwort `x`, wenn der Stichtag nicht vor dem Beginn `ab` der gelesenen Fassung liegt. -/
def abFassung {α : Type} (ab stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag ab then none else some x

/-! ## § 1: Aufgaben -/

/-- Eine Amtstätigkeit, nach der gefragt wird. -/
inductive Amtstaetigkeit where
  /-- Öffentliche Urkunden über Rechtserklärungen und Rechtsgeschäfte aufnehmen und ausfertigen. -/
  | urkundeUeberRechtsgeschaeft
  /-- Öffentliche Urkunden über rechtserhebliche Tatsachen aufnehmen und ausfertigen. -/
  | urkundeUeberTatsache
  /-- Anvertraute Urkunden verwahren. -/
  | urkundenVerwahren
  /-- Gelder und Wertpapiere zur Ausfolgung an Dritte oder zum Erlag bei Behörden übernehmen. -/
  | geldOderWertpapiereUebernehmen
  /-- Beweissicherung nach §§ 384 ff ZPO. -/
  | beweissicherung
  /-- Amtshandlungen als Gerichtskommissär nach besonderen gesetzlichen Vorschriften. -/
  | gerichtskommissaer
  /-- Eine andere Tätigkeit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1 und 2:** Ist das eine Amtstätigkeit des Notars? Die vier in Abs 1 genannten ja, ebenso die Amtshandlungen als Gerichtskommissär (Abs 2); die Beweissicherung nicht
    (OGH RS0040707, 1959); sonst sagt § 1 nichts.
    * @key p1/abs1
    * @key p1/abs2 -/
def taetigkeit1 (stichtag : Datum) (t : Amtstaetigkeit) : Option Ausgang :=
  abFassung ⟨2011, 11, 22⟩ stichtag
    (match t with
     | .urkundeUeberRechtsgeschaeft | .urkundeUeberTatsache | .urkundenVerwahren | .geldOderWertpapiereUebernehmen | .gerichtskommissaer => .besteht
     | .beweissicherung => .ausgeschlossen
     | .sonstige => .nichtGeregelt)

/-- **OGH RS0040707:** Für die Beweissicherung ist der Notar nicht zuständig. -/
theorem no_beweissicherung_nicht : taetigkeit1 ⟨2026, 12, 24⟩ .beweissicherung = some .ausgeschlossen := by decide

/-- **§ 1 Abs 2:** Auch die Amtshandlung als Gerichtskommissär ist eine Amtstätigkeit. -/
theorem no_gerichtskommissaer_amt : taetigkeit1 ⟨2026, 12, 24⟩ .gerichtskommissaer = some .besteht := by decide

/-! ## § 1a: Schriftlichkeit elektronischer Signaturen -/

/-- Wer die Signatur gesetzt oder bekräftigt hat. -/
inductive Signierende where
  /-- Vom Notar. -/
  | notar
  /-- Vor dem Notar. -/
  | vorDemNotar
  /-- Anders. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 1a:** Entfaltet die elektronische Signatur auch die Rechtswirkungen der Schriftlichkeit nach § 886 ABGB? Wenn sie bei einem Amtsgeschäft nach § 1, entsprechend
    der NO, vom oder vor dem Notar gesetzt oder bekräftigt wurde; § 4 Abs 2 SVG ist insoweit nicht anzuwenden. Außerhalb dieser Voraussetzungen sagt § 1a nichts.
    * @key p1a/t1 -/
def signaturSchriftlich1a (stichtag : Datum) (amtsgeschaeft entsprechendNO : Bool) (s : Signierende) : Option Ausgang :=
  abFassung ⟨2016, 7, 1⟩ stichtag
    (if amtsgeschaeft && entsprechendNO && s != .sonst then .besteht else .nichtGeregelt)

theorem no_signatur_schriftlich_beispiele :
    signaturSchriftlich1a ⟨2026, 12, 24⟩ true true .vorDemNotar = some .besteht ∧
    signaturSchriftlich1a ⟨2026, 12, 24⟩ true true .notar = some .besteht ∧
    signaturSchriftlich1a ⟨2026, 12, 24⟩ true false .notar = some .nichtGeregelt ∧
    signaturSchriftlich1a ⟨2026, 12, 24⟩ false true .notar = some .nichtGeregelt ∧
    signaturSchriftlich1a ⟨2016, 6, 30⟩ true true .notar = none := by decide

/-! ## § 2: Öffentliche Urkunden -/

/-- Die Urkunden des § 2. -/
inductive Notariatsurkunde where
  | notariatsakt
  | notariatsprotokoll
  | notarielleBeurkundung
  /-- Eine nach diesem Gesetz erteilte Ausfertigung. -/
  | ausfertigung
  /-- Etwas anderes, etwa eine vom Notar verfasste Privaturkunde. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 2:** Ist die vom Notar aufgenommene Urkunde oder Ausfertigung eine öffentliche Urkunde? Sie ist es, wenn bei Aufnahme und Ausfertigung alle wesentlich vorgeschriebenen
    Förmlichkeiten beobachtet wurden (Wertung); fehlt das, ist die Voraussetzung dieses Paragraphen nicht erfüllt. Zu anderen Urkunden sagt § 2 nichts.
    * @key p2/t1 -/
def oeffentlicheUrkunde2 (stichtag : Datum) (art : Notariatsurkunde) (foermlichkeiten : Wertung) : Option Ausgang :=
  abFassung ⟨1871, 9, 14⟩ stichtag
    (if art = .sonstige then .nichtGeregelt
     else match foermlichkeiten with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- **§ 2 nach OGH RS0040449 (Lesart):** Ein Notariatsakt ist nur innerhalb der Amtsbefugnisse öffentliche Urkunde.
    * @key p2/t1 -/
def urkundeNachRsp2 (stichtag : Datum) (art : Notariatsurkunde) (foermlichkeiten innerhalbAmtsbefugnis : Wertung) : Option Ausgang :=
  oeffentlicheUrkunde2 stichtag art (Wertung.und foermlichkeiten innerhalbAmtsbefugnis)

theorem no_urkunde_beispiele :
    oeffentlicheUrkunde2 ⟨2026, 12, 24⟩ .notariatsakt .ja = some .besteht ∧
    oeffentlicheUrkunde2 ⟨2026, 12, 24⟩ .notariatsprotokoll .nein = some .ausgeschlossen ∧
    oeffentlicheUrkunde2 ⟨2026, 12, 24⟩ .notarielleBeurkundung .offen = some .offen ∧
    oeffentlicheUrkunde2 ⟨2026, 12, 24⟩ .ausfertigung .ja = some .besteht ∧
    oeffentlicheUrkunde2 ⟨2026, 12, 24⟩ .sonstige .ja = some .nichtGeregelt ∧
    urkundeNachRsp2 ⟨2026, 12, 24⟩ .notariatsakt .ja .nein = some .ausgeschlossen ∧
    urkundeNachRsp2 ⟨2026, 12, 24⟩ .notariatsakt .ja .ja = some .besteht ∧
    oeffentlicheUrkunde2 ⟨1871, 9, 13⟩ .notariatsprotokoll .ja = none := by decide

/-! ## § 4: Vorläufige Einstellung -/

/-- Womit der Verstoß dargetan ist. -/
inductive Nachweismittel where
  /-- Gerichtlicher Augenschein. -/
  | augenschein
  /-- Vollbeweisende Urkunden. -/
  | vollbeweisendeUrkunden
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 4 Abs 2:** Ist die Exekution auf Begehren des Klägers vorläufig einzustellen? Die Klage nach Abs 1 ist erhoben, der Kläger begehrt die Einstellung und es ist
    durch Augenschein oder vollbeweisende Urkunden dargetan, dass der Akt mit Verletzung von Vorschriften aufgenommen oder ausgefertigt wurde, an deren Beobachtung
    die Kraft als öffentliche Urkunde oder die Exekutionsfähigkeit hängt. Andere Fälle regelt der Satz nicht (etwa die Aufschiebung nach der EO).
    * @key p4/abs2 -/
def einstellungNach4 (stichtag : Datum) (klageErhoben begehrt : Bool) (mittel : Nachweismittel) (verstossGegenKraftVorschriftDargetan : Wertung) : Option Ausgang :=
  abFassung ⟨1989, 8, 1⟩ stichtag
    (if klageErhoben && begehrt && mittel != .anderes then
       match verstossGegenKraftVorschriftDargetan with
       | .ja => .besteht
       | .nein => .nichtGeregelt
       | .offen => .offen
     else .nichtGeregelt)

theorem no_einstellung_beispiele :
    einstellungNach4 ⟨2026, 12, 24⟩ true true .augenschein .ja = some .besteht ∧
    einstellungNach4 ⟨2026, 12, 24⟩ true true .vollbeweisendeUrkunden .ja = some .besteht ∧
    einstellungNach4 ⟨2026, 12, 24⟩ true true .anderes .ja = some .nichtGeregelt ∧
    einstellungNach4 ⟨2026, 12, 24⟩ true false .augenschein .ja = some .nichtGeregelt ∧
    einstellungNach4 ⟨2026, 12, 24⟩ false true .augenschein .ja = some .nichtGeregelt ∧
    einstellungNach4 ⟨2026, 12, 24⟩ true true .augenschein .offen = some .offen ∧
    einstellungNach4 ⟨1989, 7, 31⟩ true true .augenschein .ja = none := by decide

/-! ## § 5: Vertretung und Verteidigung -/

/-- Wo der Notar auftreten will. -/
inductive Ort5 where
  /-- Außerbehördlich. -/
  | ausserbehoerdlich
  | verwaltungsbehoerde
  | verwaltungsgericht
  /-- Verfahren außer Streitsachen vor Gericht. -/
  | ausserstreitGericht
  /-- Exekutionsverfahren vor Gericht. -/
  | exekutionGericht
  /-- Zivilprozess. -/
  | zivilprozess
  /-- Verteidigung in einem Strafverfahren vor einer Verwaltungs- oder Finanzstrafbehörde. -/
  | strafbehoerde
  /-- Verteidigung vor einem Strafgericht; `bezirksgerichtZustaendig`: Dem Bezirksgericht obliegt nach § 30 Abs 1 StPO das Hauptverfahren. -/
  | strafgericht (bezirksgerichtZustaendig : Bool)
  /-- Eine andere Stelle, etwa VfGH oder VwGH. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Umstände des Abs 2. -/
structure Amtssitz5 where
  /-- Rechtsanwälte mit Kanzleisitz am Amtssitz des Notars. -/
  rechtsanwaelte : Nat
  /-- Das Bezirksgericht zieht den Notar nach der Verteilungsordnung als Gerichtskommissär heran. -/
  vomBezirksgerichtHerangezogen : Bool
  /-- Das Verfahren ist vor diesem Bezirksgericht. -/
  vorBezirksgericht : Bool
  deriving DecidableEq, Repr

/-- **§ 5 Abs 2:** Weniger als zwei Rechtsanwälte am Amtssitz, Zivilprozess oder Außerstreitsache vor einem Bezirksgericht, das den Notar als Gerichtskommissär
    heranzieht (dann auch bei Anwaltspflicht). -/
def landvertretung5 (o : Ort5) (a : Amtssitz5) : Bool :=
  decide (a.rechtsanwaelte < 2) && (o == .zivilprozess || o == .ausserstreitGericht) && a.vorBezirksgericht && a.vomBezirksgerichtHerangezogen

/-- **§ 5 Abs 1 und 2:** Darf der Notar Parteien dort vertreten bzw. verteidigen? `ausschliesslichAnwalt`: Für dieses Verfahren außer Streitsachen oder Exekutionsverfahren ist
    ausschließlich die Vertretung durch einen Rechtsanwalt vorgesehen (Wertung, etwa aus § 6 AußStrG). `nichtGeregelt`: § 5 gibt an dieser Stelle keine Befugnis
    (was andere Gesetze erlauben, ist damit nicht gesagt).
    * @key p5/abs1/satz1
    * @key p5/abs1/satz2
    * @key p5/abs2 -/
def befugnisVertretung5 (stichtag : Datum) (o : Ort5) (ausschliesslichAnwalt : Wertung) (a : Amtssitz5) : Option Ausgang :=
  abFassung ⟨2014, 1, 1⟩ stichtag
    (if landvertretung5 o a then .besteht
     else match o with
     | .ausserbehoerdlich | .verwaltungsbehoerde | .verwaltungsgericht | .strafbehoerde => .besteht
     | .ausserstreitGericht | .exekutionGericht =>
       match ausschliesslichAnwalt with
       | .ja => .ausgeschlossen
       | .nein => .besteht
       | .offen => .offen
     | .strafgericht bg => if bg then .besteht else .nichtGeregelt
     | .zivilprozess | .sonstige => .nichtGeregelt)

/-- **§ 6 Abs 1 und 2 AußStrG für den Notar:** Ist für dieses Rechtsmittelverfahren außer Streitsachen nur ein Rechtsanwalt befugt? -/
def nurAnwaltAusserstreit (i : AussStrG.Vertretung.Instanz) (art : AussStrG.Vertretung.Verfahrensart6) : Wertung :=
  Wertung.ofBool (decide (AussStrG.Vertretung.vertreterBefugt6 i art .notar = .ausgeschlossen))

/-- Ein gewöhnlicher Amtssitz mit zwei Rechtsanwälten. -/
def beispielSitz : Amtssitz5 := { rechtsanwaelte := 2, vomBezirksgerichtHerangezogen := true, vorBezirksgericht := true }

theorem no_vertretung_beispiele :
    befugnisVertretung5 ⟨2026, 12, 24⟩ .verwaltungsgericht .ja beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserbehoerdlich .offen beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .verwaltungsbehoerde .ja beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .exekutionGericht .nein beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .exekutionGericht .offen beispielSitz = some .offen ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ (.strafgericht true) .nein beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ (.strafgericht false) .nein beispielSitz = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .strafbehoerde .ja beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .sonstige .nein beispielSitz = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2013, 12, 31⟩ .ausserbehoerdlich .nein beispielSitz = none := by decide

/-- § 5 Abs 1 und 2: Ein Zivilprozess fällt nur über Abs 2 in die Befugnis: bei weniger als zwei Rechtsanwälten am Sitz und Heranziehung; bei zwei nicht. -/
theorem no_zivilprozess_nur_abs2 :
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .ja { beispielSitz with rechtsanwaelte := 1 } = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .nein beispielSitz = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .nein { beispielSitz with rechtsanwaelte := 0, vorBezirksgericht := false } = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .nein { beispielSitz with rechtsanwaelte := 0, vomBezirksgerichtHerangezogen := false } = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht .ja { beispielSitz with rechtsanwaelte := 1 } = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht .ja beispielSitz = some .ausgeschlossen := by decide

/-- § 5 Abs 2 nennt die Exekutionsverfahren nicht: Am kleinen Amtssitz ändert sich dort nichts. -/
theorem no_abs2_nicht_exekution (a : Amtssitz5) : landvertretung5 .exekutionGericht a = false := by
  simp [landvertretung5]

/-- § 6 Abs 1 AußStrG: Im Rekurs eines streitigen Außerstreitverfahrens ist nur ein Rechtsanwalt befugt; § 5 Abs 1 NO führt dann zu `ausgeschlossen`. -/
theorem no_rekurs_streitig_ohne_notar :
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht (nurAnwaltAusserstreit .rekurs (.sonstiges true)) beispielSitz = some .ausgeschlossen ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht (nurAnwaltAusserstreit .rekurs .verlassenschaft) beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht (nurAnwaltAusserstreit .erste (.sonstiges true)) beispielSitz = some .besteht := by decide

/-- **§ 5 Abs 3:** Muss der Notar die Mitwirkung versagen? Bei einem verbotenen, verdächtigen oder zum Schein vorgegebenen Geschäft.
    * @key p5/abs3 -/
def mitwirkungVersagen5 (stichtag : Datum) (verboten verdaechtig zumSchein : Wertung) : Option Wertung :=
  abFassung ⟨2014, 1, 1⟩ stichtag (Wertung.oder verboten (Wertung.oder verdaechtig zumSchein))

theorem no_versagen_beispiele :
    mitwirkungVersagen5 ⟨2026, 12, 24⟩ .nein .ja .nein = some .ja ∧
    mitwirkungVersagen5 ⟨2026, 12, 24⟩ .nein .nein .nein = some .nein ∧
    mitwirkungVersagen5 ⟨2026, 12, 24⟩ .offen .nein .nein = some .offen ∧
    mitwirkungVersagen5 ⟨2026, 12, 24⟩ .nein .nein .ja = some .ja ∧
    mitwirkungVersagen5 ⟨2026, 12, 24⟩ .ja .nein .nein = some .ja := by decide

/-- **§ 5 Abs 4:** Fehlt bei einer vom Notar verfassten Eingabe seine Unterschrift?
    * @key p5/abs4 -/
def eingabeUnterschriftFehlt5 (vomNotarVerfasst unterschrieben : Bool) : Bool :=
  vomNotarVerfasst && !unterschrieben

/-- Wo sich der Notar auf die Vollmacht beruft. -/
inductive Stelle5 where
  | gericht
  | verwaltungsbehoerde
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 5 Abs 4a:** Ist neben der Berufung auf die Bevollmächtigung ihr urkundlicher Nachweis nötig? Vor Gerichten und Verwaltungsbehörden nicht (`ausgeschlossen`); ohne Berufung oder vor
    anderen Stellen sagt Abs 4a nichts (`nichtGeregelt`).
    * @key p5/abs4a -/
def vollmachtNachweisNoetig5 (stichtag : Datum) (s : Stelle5) (beruftSichAufVollmacht : Bool) : Option Ausgang :=
  abFassung ⟨2014, 1, 1⟩ stichtag
    (if beruftSichAufVollmacht && s != .sonstige then .ausgeschlossen else .nichtGeregelt)

theorem no_vollmacht_beispiele :
    vollmachtNachweisNoetig5 ⟨2026, 12, 24⟩ .gericht true = some .ausgeschlossen ∧
    vollmachtNachweisNoetig5 ⟨2026, 12, 24⟩ .verwaltungsbehoerde true = some .ausgeschlossen ∧
    vollmachtNachweisNoetig5 ⟨2026, 12, 24⟩ .sonstige true = some .nichtGeregelt ∧
    vollmachtNachweisNoetig5 ⟨2026, 12, 24⟩ .gericht false = some .nichtGeregelt ∧
    eingabeUnterschriftFehlt5 true false = true ∧ eingabeUnterschriftFehlt5 true true = false ∧ eingabeUnterschriftFehlt5 false false = false := by decide

/-! ## § 5a: Privaturkunde vor dem Notar -/

/-- Die Pflichten des § 5a, soweit er anzuwenden ist. -/
inductive Pflicht5a where
  /-- Identität an Hand eines amtlichen Lichtbildausweises prüfen. -/
  | identitaetPruefen
  /-- Umfassend über Gestaltung und Rechtswirkungen belehren. -/
  | belehren
  /-- Sich vergewissern, dass die Partei Tragweite und Auswirkungen verstanden hat. -/
  | verstaendnisVergewissern
  /-- Die Urkunde unter Hinweis auf § 5a auch selbst unterfertigen. -/
  | unterfertigen
  deriving DecidableEq, Repr

/-- **§ 5a:** Die Pflichten, wenn das Gesetz vorsieht, dass eine Privaturkunde vor einem Notar zu errichten ist, ohne ein Beglaubigungserfordernis zu verlangen.
    Sonst sagt § 5a nichts (leere Liste).
    * @key p5a/t1/satz1
    * @key p5a/t1/satz2 -/
def pflichten5a (stichtag : Datum) (vorNotarZuErrichten beglaubigungVerlangt : Bool) : Option (List Pflicht5a) :=
  abFassung ⟨2008, 1, 1⟩ stichtag
    (if vorNotarZuErrichten && !beglaubigungVerlangt then [.identitaetPruefen, .belehren, .verstaendnisVergewissern, .unterfertigen] else [])

theorem no_pflichten_5a_beispiele :
    (pflichten5a ⟨2026, 12, 24⟩ true false).map List.length = some 4 ∧ pflichten5a ⟨2026, 12, 24⟩ true true = some [] ∧
    pflichten5a ⟨2026, 12, 24⟩ false false = some [] ∧ pflichten5a ⟨2007, 12, 31⟩ true false = none := by decide

/-- Jede Funktion antwortet ab dem Tag der gelesenen Fassung und am Vortag nicht; die vier Pflichten des § 5a. -/
theorem no_wirkungskreis_stichtage :
    (taetigkeit1 ⟨2011, 11, 22⟩ .beweissicherung).isSome = true ∧
    (taetigkeit1 ⟨2011, 11, 21⟩ .beweissicherung).isSome = false ∧
    (signaturSchriftlich1a ⟨2016, 7, 1⟩ true true .notar).isSome = true ∧
    (signaturSchriftlich1a ⟨2016, 6, 30⟩ true true .notar).isSome = false ∧
    (oeffentlicheUrkunde2 ⟨1871, 9, 14⟩ .sonstige .ja).isSome = true ∧
    (oeffentlicheUrkunde2 ⟨1871, 9, 13⟩ .sonstige .ja).isSome = false ∧
    (einstellungNach4 ⟨1989, 8, 1⟩ false false .anderes .nein).isSome = true ∧
    (einstellungNach4 ⟨1989, 7, 31⟩ false false .anderes .nein).isSome = false ∧
    (befugnisVertretung5 ⟨2014, 1, 1⟩ .zivilprozess .nein beispielSitz).isSome = true ∧
    (befugnisVertretung5 ⟨2013, 12, 31⟩ .zivilprozess .nein beispielSitz).isSome = false ∧
    (mitwirkungVersagen5 ⟨2014, 1, 1⟩ .nein .nein .nein).isSome = true ∧
    (mitwirkungVersagen5 ⟨2013, 12, 31⟩ .nein .nein .nein).isSome = false ∧
    (vollmachtNachweisNoetig5 ⟨2014, 1, 1⟩ .sonstige true).isSome = true ∧
    (vollmachtNachweisNoetig5 ⟨2013, 12, 31⟩ .sonstige true).isSome = false ∧
    (pflichten5a ⟨2008, 1, 1⟩ false false).isSome = true ∧
    (pflichten5a ⟨2007, 12, 31⟩ false false).isSome = false ∧
    pflichten5a ⟨2026, 12, 24⟩ true false = some [.identitaetPruefen, .belehren, .verstaendnisVergewissern, .unterfertigen] := by decide

end AustrianLawLean.NO.Wirkungskreis
