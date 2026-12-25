import AustrianLawLean.UbG.Fristen
import AustrianLawLean.WettbG.Anmeldegebuehr
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kartellgesetz 2005: Prüfung von Zusammenschlüssen, Fristen und Durchführungsverbot (§§ 10 Abs 4, 11, 12, 13, 14, 17 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 10 (`NOR40277133`), § 11 (`NOR40277134`),
§ 12 (`NOR40236033`), § 13 (`NOR40277135`), § 14 (`NOR40277136`) und § 17 (`NOR40065802`). § 10, § 11, § 13 und § 14 gelten in dieser Fassung seit
24. April 2026 (Verweise auf das Europäische Medienfreiheitsgesetz und das europäische Gremium für Mediendienste). Eine Abfrage mit
`--datum 2028-01-01` liefert für § 11 und § 14 dieselben Dokumentnummern wie die geltende Fassung; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 10 Abs 4 KartG (Satz 1):** „Jeder Unternehmer, dessen rechtliche oder wirtschaftliche Interessen durch den Zusammenschluss berührt werden,
  kann binnen 14 Tagen ab der Bekanntmachung nach Abs. 3 gegenüber der Bundeswettbewerbsbehörde und dem Bundeskartellanwalt eine schriftliche
  Äußerung abgeben; […]“
* **§ 11 Abs 1 KartG:** „Binnen vier Wochen nach dem Einlangen der dem § 10a WettbG entsprechenden Anmeldung bei der Bundeswettbewerbsbehörde können die
  Amtsparteien (§ 40) beim Kartellgericht die Prüfung des Zusammenschlusses beantragen.“
* **§ 11 Abs 1a KartG:** „Die Frist nach Abs. 1 verlängert sich auf sechs Wochen, wenn dies der Anmelder innerhalb der vierwöchigen Frist gegenüber der
  Bundeswettbewerbsbehörde begehrt. […]“
* **§ 11 Abs 1b KartG:** „Bei Medienzusammenschlüssen, bei denen innerhalb der Frist nach Abs. 1 eine begründete schriftliche Empfehlung der KommAustria
  (§ 10 Abs. 4a WettbG) bei der Bundeswettbewerbsbehörde einlangt, verlängert sich die Frist nach Abs. 1 auf sechs Wochen. Langt innerhalb der Frist nach Abs. 1
  die Mitteilung der KommAustria über die Befassung des europäischen Gremiums für Mediendienste gemäß der Verordnung (EU) Nr. 2024/1083 bei der
  Bundeswettbewerbsbehörde ein, so verlängert sich die Frist nach Abs. 1 auf acht Wochen. […]“
* **§ 11 Abs 4 KartG (Satz 1):** „Vor Ablauf der Frist können die Amtsparteien gegenüber dem Anmelder auf die Stellung eines Prüfungsantrags verzichten.“
* **§ 12 Abs 1 KartG:** „Wenn die Prüfung des Zusammenschlusses beantragt worden ist, hat das Kartellgericht 1. den Antrag zurückzuweisen, wenn kein
  anmeldebedürftiger Zusammenschluss vorliegt; 2. den Zusammenschluss zu untersagen, wenn zu erwarten ist, dass a. durch den Zusammenschluss eine
  marktbeherrschende Stellung (§ 4) entsteht oder verstärkt wird oder b. wirksamer Wettbewerb sonst erheblich behindert wird; oder, wenn dies nicht der Fall
  ist, 3. auszusprechen, dass der Zusammenschluss nicht untersagt wird.“
* **§ 12 Abs 2 KartG:** „Trotz Vorliegens der Untersagungsvoraussetzungen nach Abs. 1 hat das Kartellgericht auszusprechen, dass der Zusammenschluss nicht
  untersagt wird, wenn 1. zu erwarten ist, dass durch den Zusammenschluss auch Verbesserungen der Wettbewerbsbedingungen eintreten, die die Nachteile des
  Zusammenschlusses überwiegen, 2. der Zusammenschluss zur Erhaltung oder Verbesserung der internationalen Wettbewerbsfähigkeit der beteiligten Unternehmen
  notwendig und volkswirtschaftlich gerechtfertigt ist, oder 3. die volkswirtschaftlichen Vorteile die Nachteile des Zusammenschlusses erheblich überwiegen.“
* **§ 12 Abs 3 KartG (Satz 1):** „Wenn die Voraussetzungen sonst nicht gegeben sind, kann das Kartellgericht den Ausspruch, dass der Zusammenschluss nicht
  untersagt wird, mit entsprechenden Beschränkungen oder Auflagen verbinden.“
* **§ 13 Abs 1 KartG:** „Ein Medienzusammenschluss ist nach § 12 auch dann zu untersagen, wenn zu erwarten ist, dass durch den Zusammenschluss die Medienvielfalt
  oder die redaktionelle Unabhängigkeit beeinträchtigt wird, wobei insbesondere die Kriterien gemäß Art. 22 Abs. 2 der Verordnung (EU) Nr. 2024/1083 zu
  berücksichtigen sind. § 12 Abs. 2 Z 2 gilt auch für diesen Fall.“
* **§ 14 Abs 1 KartG:** „Das Kartellgericht darf den Zusammenschluss nur binnen fünf Monaten nach dem Einlangen des Prüfungsantrags bzw. des ersten von zwei
  Prüfungsanträgen untersagen. Diese Frist verlängert sich auf sechs Monate, wenn dies der Anmelder innerhalb der fünfmonatigen Frist gegenüber dem
  Kartellgericht begehrt oder wenn innerhalb der fünfmonatigen Frist die Mitteilung der KommAustria über die Befassung des europäischen Gremiums für
  Mediendienste gemäß der Verordnung (EU) Nr. 2024/1083 beim Kartellgericht einlangt. Nach Ablauf dieser Fristen und nach Zurückziehung des oder der
  Prüfungsanträge hat das Kartellgericht das Prüfungsverfahren einzustellen.“
* **§ 14 Abs 2 KartG:** „Über Rekurse gegen die Entscheidung des Kartellgerichts hat das Kartellobergericht binnen zwei Monaten nach dem Einlangen der Akten zu
  entscheiden.“
* **§ 17 Abs 1 KartG:** „Ein anmeldebedürftiger Zusammenschluss darf erst durchgeführt werden, wenn die Amtsparteien auf die Stellung eines Prüfungsantrags
  verzichtet oder innerhalb der Antragsfrist keinen Prüfungsantrag gestellt haben. Wenn ein Prüfungsantrag gestellt worden ist, dürfen sie erst nach Einstellung
  des Prüfungsverfahrens oder nach Rechtskraft der Entscheidung durchgeführt werden, womit das Kartellgericht den Antrag zurückgewiesen oder den
  Zusammenschluss nicht untersagt hat.“
* **§ 17 Abs 2 KartG:** „Wenn ein Zusammenschluss mit Beschränkungen oder Auflagen im Sinn des § 12 Abs. 3 nicht untersagt worden ist, ist die Durchführung des
  Zusammenschlusses anders als mit diesen Beschränkungen oder Auflagen verboten. Gleiches gilt, wenn sich die am Zusammenschluss beteiligten Unternehmer
  gegenüber einer Amtspartei (§ 40) zur Einhaltung von Beschränkungen oder Auflagen verpflichtet haben, um die Unterlassung oder Zurückziehung eines
  Prüfungsantrags zu erreichen.“
* **§ 17 Abs 3 KartG:** „Verträge sind unwirksam, soweit sie dem Durchführungsverbot widersprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §11"`, `"§12"`, `"§14"` und `"§17"` (`--gericht Justiz --text`); zu § 14 kein Treffer.
* **OGH RS0121876** (zu § 11 Abs 1 KartG 2005): »Die Frist des §11 Abs 1 KartG zur Einbringung eines Prüfungsantrages ist als Verfahrenseinleitungsfrist eine
  prozessuale Frist, für deren Einhaltung die Postaufgabe am letzten Tag der Frist ausreicht.« Folgesatz des Rechtssatzes: Wiedereinsetzung in den vorigen
  Stand gegen die Versäumung der Frist ist nicht zulässig. Das Modell prüft deshalb Einbringung am letzten Tag (`antragRechtzeitig`).
* **OGH RS0134923** (zu § 17 KartG 2005): »Der Verstoß gegen das Durchführungsverbot endet mit dem vorzeitigen Prüfungsverzicht beider Amtsparteien.«
* **OGH RS0124420** (zu § 12 KartG 2005): »Bei der Prüfung eines Zusammenschlusses ist eine Prognoseentscheidung über die Auswirkung des
  Zusammenschlussvorhabens auf die Wettbewerbsbedingungen zu treffen.« Die Prognose ist im Modell Eingabe (`Pruefung`).
* **OGH RS0130902** (zu § 12 Abs 3 KartG 2005): »‚Auflage‘ ist eine Anordnung, mit der den am Zusammenschluss beteiligten Unternehmen ein bestimmtes Tun, Dulden oder Unterlassen vorgeschrieben wird. Sie müssen so beschaffen sein, dass sie entweder eine marktbeherrschende Stellung nicht entstehen lassen oder deren Verstärkung verhindern oder die Marktbeherrschungseffekte derart abfedern, dass einer der Rechtsfertigungsgründe nach § 12 Abs 2 KartG 2005 verwirklicht wird.« (so im RIS-Text, »Rechtsfertigungsgründe« ohne „t“.)

## Modellannahmen

* Fristen nach Tagen, Wochen und Monaten: Das KartG sagt nichts zur Berechnung, aber § 38 KartG ordnet das Verfahren außer Streitsachen an (AußStrG; dessen § 23
  Abs 1 erklärt die Fristregeln der ZPO für sinngemäß anwendbar). Das Modell rechnet daher nach den §§ 125, 126 ZPO wie `UbG.Fristen` (der Ereignistag zählt nicht, Fristende
  an einem Samstag, Sonntag, Feiertag oder Karfreitag verschiebt sich auf den nächsten anderen Tag; Feiertage nach § 7 Abs 2 ARG). Das ist eine Lesart:
  Zu den Fristen des § 11 hat der OGH nur die Aussage RS0121876 (prozessuale Frist, Postaufgabe genügt).
* Die Frist des § 11 Abs 1 beginnt nach § 10a Abs 2 WettbG erst mit ordnungsgemäßer Vergebührung, frühestens mit Einlangen (`WettbG.Anmeldegebuehr.fristbeginn`). Die
  Verlängerungsereignisse (Begehren des Anmelders, Empfehlung der KommAustria, Mitteilung über das Gremium) wirken nur, wenn sie **innerhalb** der ersten vierwöchigen
  Frist liegen. Treffen mehrere zusammen, gilt die längste Frist (Lesart; Wortlaut: „verlängert sich auf“ je Ereignis).
  Ein Begehren vor dem Fristbeginn (etwa mit der Anmeldung, vor der Vergebührung) verlängert im Modell nichts (`inGrundfrist`: nicht vor dem Fristbeginn); ob es wirkt, sagt der Wortlaut („innerhalb der vierwöchigen Frist“) nicht ausdrücklich.
  Das Modell rechnet dann mit der kürzeren Frist und erlaubt die Durchführung früher, als wenn das Begehren wirkte (offen).
  Issue #145, teilweise: § 11 Abs 1a KartG stammt nicht aus dem KaWeRÄG 2021, sondern aus dem KaWeRÄG 2012 (BGBl. I Nr. 13/2013; die Fassung vom 1. 3. 2013 hat ihn, die vom 1. 1. 2009 nicht). Die Erläuterungen zur Regierungsvorlage (1804 d.B. XXIV. GP, „Zu Z 11 und 12 (§ 11 Abs. 1a und § 14 Abs. 1)“) sagen:
  „Der Vorschlag greift die Anregung auf, die Möglichkeit der Verlängerung der Fristen im Zusammenschlussverfahren auf Antrag der Anmelder nach Vorbild des Art. 10 der EG-Fusionskontrollverordnung („Stop-the-clock-Verfahren“) in das Kartellgesetz einzuführen.“ und „Um unnötige Prüfungsanträge zu vermeiden, schlägt der Entwurf darüber hinaus eine ebenfalls zeitlich beschränkte Möglichkeit der Verlängerung der Frist für den Prüfungsantrag vor.“
  Zum Zeitpunkt des Begehrens (mit der Anmeldung, vor der Vergebührung) sagen diese Materialien und der Ausschussbericht (2035 d.B. XXIV. GP) nichts; in der Rechtsprechung des OGH als Kartellobergericht (RIS Justiz, Abfragen nach Norm und Schlagworten) fand sich dazu keine Entscheidung. Materialien binden die Gerichte nicht; das Modell bleibt bei der Lesart oben.
* § 14: Die Entscheidungsfrist läuft ab dem Einlangen des ersten Prüfungsantrags; fünf Monate werden kalendermäßig gerechnet (derselbe Tag im Zielmonat, sonst der letzte Tag
  des Monats); das Begehren und die Mitteilung wirken nur innerhalb der Fünfmonatsfrist. „Untersagen darf“ das Kartellgericht bis einschließlich zum Endtag.
* § 12: Die Voraussetzungen der Untersagung (marktbeherrschende Stellung, erhebliche Behinderung, bei Medienzusammenschlüssen Medienvielfalt) und die Rechtfertigungsgründe sind
  Eingaben. Für den Untersagungsgrund der Medienvielfalt gilt nur § 12 Abs 2 Z 2 (§ 13 Abs 1 Satz 2). Auflagen (Abs 3) beseitigen die Untersagung, wenn der Aufrufer sie
  als ausreichend ansieht (RS0130902; Lesart des Abs 3 Satz 1 „wenn die Voraussetzungen sonst nicht gegeben sind“).
* § 17: Ohne Prüfungsantrag ist die Durchführung erst nach Ablauf der Antragsfrist erlaubt (am Tag danach) oder nach Verzicht beider Amtsparteien (der Wortlaut sagt
  „die Amtsparteien“: das Modell nimmt den Verzicht als einen Wert, den der Aufrufer für beide setzt). Nach Einstellung des Verfahrens ist sie erlaubt, nach Zurückweisung oder
  Nichtuntersagung erst bei Rechtskraft.
* § 17 Abs 3: Ob ein Vertrag dem Durchführungsverbot widerspricht, beurteilt sich nach dem Tag, an dem er den Zusammenschluss vollzieht. Ob er gültig wird, wenn das Verbot später endet, sagt der Text nicht („Verträge sind unwirksam, soweit sie dem
  Durchführungsverbot widersprechen.“). Gesucht am 25. Dezember 2026: Rechtssätze zu § 17 KartG 2005, Volltexte zu Durchführungsverbot und unwirksam, schwebend oder rückwirkend, ErläutRV 926 BlgNR XXII. GP. Nichts davon beantwortet die Frage, das Modell antwortet `offen`.

## Befunde

* Die vierwöchige Frist läuft nicht vor der Vergebührung (`pruefungsfrist_beispiele`); mit dem Begehren des Anmelders wird aus vier Wochen sechs, nur wenn das Begehren innerhalb
  der vier Wochen kommt (`verlaengerung_nur_in_frist`).
* Die Frist wird nie kürzer, wenn ein Verlängerungsereignis dazukommt (`frist_nie_kuerzer`).
* Der Zusammenschluss darf in der Zeit zwischen Anmeldung und Fristablauf nicht durchgeführt werden (`durchfuehrung_beispiele`); ein Verstoß ist als Geldbuße bis 10 % des Gesamtumsatzes bedroht
  (siehe `KartG.Geldbusse`; maßgeblich ist nach OGH RS0134925 das Geschäftsjahr vor der Entscheidung, nicht vor dem Verstoß).
* **Ausgewiesen:** `verlaengerung_nur_in_frist`, `frist_nie_kuerzer`, `medienvielfalt_nur_z2`, `zurueckweisung_genau_wenn`, `untersagt_verboten` und `durchfuehrung_mit_auflagen` entfalten `pruefungsfristWochen`, `untersagungsgrund`, `entscheide`
  und `durchfuehrung`; Inhalt haben die Fristbeispiele (`pruefungsfrist_beispiele`, `verlaengerung_medien_beispiele`, `entscheidungsfrist_beispiele`) und die Beispiele zum Durchführungsverbot.
* Auflagen ändern das Ergebnis von `Entscheidung.untersagung` zu `Entscheidung.nichtUntersagtMitAuflagen`, aber die Durchführung ist dann nur mit den Auflagen erlaubt (`durchfuehrung_mit_auflagen`).

## Nicht modelliert

* @nicht-modelliert 20004174/p10/abs1: Anmelden darf jeder beteiligte Unternehmer. Der Rest regelt Form und Inhalt; ob die Angaben genau und erschöpfend sind, ist eine Einzelfrage.
* @nicht-modelliert 20004174/p10/abs2: Verordnung über Formblätter.
* @nicht-modelliert 20004174/p10/abs3: Weiterleitung und Bekanntmachung durch die Bundeswettbewerbsbehörde.
* @nicht-modelliert 20004174/p10/abs4/satz2, 20004174/p10/abs4/satz3: Der Einschreiter hat kein Recht auf eine bestimmte Behandlung; die Amtsparteien verständigen einander.
* @nicht-modelliert 20004174/p11/abs1a/satz2, 20004174/p11/abs1a/satz3, 20004174/p11/abs1b/satz3, 20004174/p11/abs2, 20004174/p11/abs4/satz2: Verständigungen, Hinweise und Bekanntmachungen im Verfahren.
* @nicht-modelliert 20004174/p11/abs3: Äußerungen anderer Unternehmer; sie werden dadurch nicht Partei.
* @nicht-modelliert 20004174/p12/abs3/satz2: Das Gericht kann Auflagen später ändern oder aufheben, wenn sich die Umstände ändern; veröffentlicht wird das nach `KartG.AntragUndVeroeffentlichung`.
* @nicht-modelliert 20004174/p13/abs2: Umschreibung der Medienvielfalt; ob sie beeinträchtigt ist, ist Eingabe.
* Ein Prüfungsantrag, der am letzten Tag zur Post gegeben wird und erst danach einlangt (RS0121876, `antragRechtzeitig` ist darauf ausgelegt): `durchfuehrung` nimmt `antragGestellt` und `antragsfristEnde` als gegeben, der Aufrufer muss
  einen solchen Antrag also selbst berücksichtigen.
* Die Äußerung Dritter im Prüfungsverfahren (§ 11 Abs 3), die Bekanntmachung (§ 10 Abs 3), der Verzicht auf Prüfungsantrag im Einzelnen, Rekursverfahren, Gebühren (§ 54), das
  Verfahren vor dem Gremium für Mediendienste, Uhrzeiten und Einlangen nach Amtsschluss, einstweilige Verfügungen (§ 48).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 Abs 4, 11, 12, 13, 14, 17 KartG, OGH RS0121876, RS0134923, RS0124420, RS0130902 | `pruefungsfrist_beispiele`, `verlaengerung_nur_in_frist`, `frist_nie_kuerzer`, `entscheidungsfrist_beispiele`, `entscheide_beispiele`, `medienvielfalt_nur_z2`, `zurueckweisung_genau_wenn`, `durchfuehrung_beispiele`, `untersagt_verboten`, `durchfuehrung_mit_auflagen`, `kartg_einstellung`, `kartg_verzicht`, `kartg_vertrag_unwirksam`

namespace AustrianLawLean.KartG.Pruefverfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.UbG.Fristen (fristendeTage fristendeWochen fristendeMonate)
open AustrianLawLean.WettbG.Anmeldegebuehr (fristbeginn)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 10 Abs 4 KartG: Das Ende der Äußerungsfrist von 14 Tagen ab der Bekanntmachung (der Tag der Bekanntmachung zählt nicht mit).
    * @key 20004174/p10/abs4/satz1 -/def aeusserungsfristEnde (bekanntmachung : Tag) : Tag := fristendeTage bekanntmachung 14

/-- Die Anmeldung und die Ereignisse, die die Antragsfrist des § 11 Abs 1 verlängern. -/
structure Anmeldung where
  /-- Tag des Einlangens der Anmeldung bei der Bundeswettbewerbsbehörde. -/
  einlangen : Tag
  /-- Tag, an dem die Pauschalgebühr ordnungsgemäß entrichtet und nachgewiesen ist (WettbG § 10a Abs 2); `none`: noch nicht. -/
  vergebuehrtAm : Option Tag
  /-- Tag des Begehrens des Anmelders um Verlängerung auf sechs Wochen (Abs 1a). -/
  begehrenAm : Option Tag := none
  /-- Medienzusammenschluss (für Abs 1b). -/
  medien : Bool := false
  /-- Tag, an dem die begründete Empfehlung der KommAustria einlangt (Abs 1b Satz 1). -/
  empfehlungAm : Option Tag := none
  /-- Tag, an dem die Mitteilung über die Befassung des europäischen Gremiums für Mediendienste einlangt (Abs 1b Satz 2). -/
  gremiumAm : Option Tag := none
  deriving DecidableEq, Repr

/-- § 11 Abs 1 KartG: Das Ende der Grundfrist von vier Wochen (ab Fristbeginn); `none`, wenn die Frist noch nicht läuft. -/
def grundfristEnde (a : Anmeldung) : Option Tag :=
  (fristbeginn a.einlangen a.vergebuehrtAm).map (fun b => fristendeWochen b 4)

/-- Das Ereignis `t` liegt innerhalb der vierwöchigen Frist: nicht vor dem Fristbeginn und nicht nach dem Endtag der Grundfrist. -/
def inGrundfrist (a : Anmeldung) (t : Option Tag) : Bool :=
  match fristbeginn a.einlangen a.vergebuehrtAm, grundfristEnde a, t with
  | some b, some e, some x => decide (b ≤ x) && decide (x ≤ e)
  | _, _, _ => false

/-- § 11 Abs 1, 1a und 1b KartG: Die Länge der Antragsfrist in Wochen. Vier; sechs bei einem Begehren des Anmelders oder einer Empfehlung der KommAustria (nur bei
    Medienzusammenschlüssen); acht bei der Mitteilung über das Gremium (nur bei Medienzusammenschlüssen). Die Ereignisse müssen innerhalb der ersten vier Wochen
    liegen; treffen mehrere zusammen, gilt die längste Frist.
    * @key 20004174/p11/abs1a/satz1, 20004174/p11/abs1b/satz1, 20004174/p11/abs1b/satz2 -/def pruefungsfristWochen (a : Anmeldung) : Nat :=
  max 4 (max (if inGrundfrist a a.begehrenAm then 6 else 0)
    (max (if a.medien && inGrundfrist a a.empfehlungAm then 6 else 0)
      (if a.medien && inGrundfrist a a.gremiumAm then 8 else 0)))

/-- § 11 Abs 1 KartG: Der letzte Tag, an dem die Amtsparteien die Prüfung beantragen können; `none`, solange die Pauschalgebühr nicht ordnungsgemäß entrichtet ist.
    * @key 20004174/p11/abs1 -/def pruefungsfristEnde (a : Anmeldung) : Option Tag :=
  (fristbeginn a.einlangen a.vergebuehrtAm).map (fun b => fristendeWochen b (pruefungsfristWochen a))

/-- OGH RS0121876: Für die Einhaltung der Frist des § 11 Abs 1 genügt die Postaufgabe am letzten Tag (prozessuale Frist). `einbringung` ist der Tag der Postaufgabe oder des
    Einlangens beim Kartellgericht. -/
def antragRechtzeitig (a : Anmeldung) (einbringung : Tag) : Bool :=
  match pruefungsfristEnde a with
  | some e => decide (einbringung ≤ e)
  | none => true

/-- § 14 Abs 1 KartG: Das Ende der Entscheidungsfrist des Kartellgerichts (der letzte Tag, an dem es untersagen darf): fünf Monate ab Einlangen des (ersten) Prüfungsantrags; sechs
    Monate, wenn der Anmelder es innerhalb der fünf Monate begehrt oder die Mitteilung über das Gremium innerhalb der fünf Monate einlangt.
    * @key 20004174/p14/abs1/satz1, 20004174/p14/abs1/satz2 -/def entscheidungsfristEnde (antragEinlangen : Tag) (begehrenAm gremiumAm : Option Tag) : Tag :=
  let ende5 := fristendeMonate (Datum.ofTag antragEinlangen) 5
  let innen (t : Option Tag) : Bool :=
    match t with
    | some x => decide (antragEinlangen ≤ x) && decide (x ≤ ende5)
    | none => false
  if innen begehrenAm || innen gremiumAm then fristendeMonate (Datum.ofTag antragEinlangen) 6 else ende5

/-- § 14 Abs 1 KartG: Das Kartellgericht darf am Tag `t` noch untersagen (spätestens am Endtag der Entscheidungsfrist). -/
def untersagungMoeglich (antragEinlangen : Tag) (begehrenAm gremiumAm : Option Tag) (t : Tag) : Bool :=
  decide (t ≤ entscheidungsfristEnde antragEinlangen begehrenAm gremiumAm)

/-- § 14 Abs 1 Satz 3 KartG: Muss das Kartellgericht das Prüfungsverfahren am Tag `t` einstellen? `zurueckgezogen`: Alle Prüfungsanträge sind zurückgezogen. `entschieden`: Das Kartellgericht hat in der Frist entschieden.
    * @key 20004174/p14/abs1/satz3 -/
def einzustellen (antragEinlangen : Tag) (begehrenAm gremiumAm : Option Tag) (zurueckgezogen entschieden : Bool) (t : Tag) : Bool :=
  zurueckgezogen || (!entschieden && decide (entscheidungsfristEnde antragEinlangen begehrenAm gremiumAm < t))

/-- § 11 Abs 4 Satz 1 KartG: Kann eine Amtspartei am Tag `t` noch auf den Prüfungsantrag verzichten? Nur vor Ablauf der Antragsfrist (`pruefungsfristEnde`), also auch am letzten Tag und schon, bevor sie läuft (`none`).
    * @key 20004174/p11/abs4/satz1 -/
def verzichtMoeglich (antragsfristEnde : Option Tag) (t : Tag) : Bool :=
  match antragsfristEnde with
  | some e => decide (t ≤ e)
  | none => true

/-- § 14 Abs 2 KartG: Das Ende der Frist von zwei Monaten für das Kartellobergericht ab Einlangen der Akten.
    * @key 20004174/p14/abs2 -/def rekursFristEnde (aktenEinlangen : Tag) : Tag := fristendeMonate (Datum.ofTag aktenEinlangen) 2

/-- § 12 Abs 1 bis 3 und § 13 Abs 1 KartG: Der Ausgang der Prüfung. -/
inductive Entscheidung where
  /-- Antrag zurückgewiesen, weil kein anmeldebedürftiger Zusammenschluss vorliegt (§ 12 Abs 1 Z 1). -/
  | zurueckweisung
  /-- Zusammenschluss untersagt (§ 12 Abs 1 Z 2). -/
  | untersagung
  /-- Ausspruch, dass der Zusammenschluss nicht untersagt wird (§ 12 Abs 1 Z 3 oder Abs 2). -/
  | nichtUntersagt
  /-- Nicht untersagt, aber mit Beschränkungen oder Auflagen (§ 12 Abs 3). -/
  | nichtUntersagtMitAuflagen
  deriving DecidableEq, Repr

/-- Die Prognose und die Rechtfertigungsgründe der Prüfung (Eingaben). -/
structure Pruefung where
  /-- Es liegt ein anmeldebedürftiger Zusammenschluss vor (§ 9). -/
  anmeldebeduerftig : Bool
  /-- § 12 Abs 1 Z 2 lit a: Eine marktbeherrschende Stellung entsteht oder wird verstärkt. -/
  marktbeherrschung : Bool
  /-- § 12 Abs 1 Z 2 lit b: Wirksamer Wettbewerb wird sonst erheblich behindert. -/
  wettbewerbBehindert : Bool
  /-- § 13 Abs 1: Bei einem Medienzusammenschluss werden Medienvielfalt oder redaktionelle Unabhängigkeit beeinträchtigt. -/
  medienBeeintraechtigt : Bool := false
  /-- § 12 Abs 2 Z 1: Verbesserungen der Wettbewerbsbedingungen überwiegen die Nachteile. -/
  verbesserung : Bool := false
  /-- § 12 Abs 2 Z 2: notwendig für die internationale Wettbewerbsfähigkeit und volkswirtschaftlich gerechtfertigt. -/
  wettbewerbsfaehigkeit : Bool := false
  /-- § 12 Abs 2 Z 3: Die volkswirtschaftlichen Vorteile überwiegen die Nachteile erheblich. -/
  volkswirtschaft : Bool := false
  /-- Das Kartellgericht verbindet den Ausspruch mit Beschränkungen oder Auflagen (§ 12 Abs 3); beseitigen sie nach Ansicht des Aufrufers die Untersagungsgründe, wird nicht untersagt. -/
  mitAuflagen : Bool := false
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Z 2 und Abs 2, § 13 Abs 1 KartG: Die Untersagungsvoraussetzungen bleiben bestehen: wettbewerbliche Gründe, soweit kein Rechtfertigungsgrund der Z 1 bis 3 vorliegt; die
    Medienvielfalt, soweit nicht § 12 Abs 2 Z 2 gilt.
    * @key 20004174/p12/abs1/z2, 20004174/p12/abs2, 20004174/p13/abs1 -/def untersagungsgrund (p : Pruefung) : Bool :=
  ((p.marktbeherrschung || p.wettbewerbBehindert) && !(p.verbesserung || p.wettbewerbsfaehigkeit || p.volkswirtschaft)) ||
  (p.medienBeeintraechtigt && !p.wettbewerbsfaehigkeit)

/-- § 12 KartG: Die Entscheidung des Kartellgerichts.
    * @key 20004174/p12/abs1, 20004174/p12/abs3/satz1 -/def entscheide (p : Pruefung) : Entscheidung :=
  if !p.anmeldebeduerftig then .zurueckweisung
  else if untersagungsgrund p then (if p.mitAuflagen then .nichtUntersagtMitAuflagen else .untersagung)
  else (if p.mitAuflagen then .nichtUntersagtMitAuflagen else .nichtUntersagt)

/-- Die Rechtsfolge für die Durchführung eines Zusammenschlusses nach § 17 KartG. -/
inductive Durchfuehrung where
  /-- Durchführung erlaubt. -/
  | frei
  /-- Durchführung nur mit den Beschränkungen oder Auflagen erlaubt (§ 17 Abs 2). -/
  | nurMitAuflagen
  /-- Durchführung verboten (§ 17 Abs 1). -/
  | verboten
  deriving DecidableEq, Repr

/-- Der Ausgang eines Prüfungsverfahrens nach § 17 Abs 1 und 2 KartG. -/
inductive Ausgang where
  /-- Prüfungsverfahren eingestellt (§ 14 Abs 1: Fristablauf oder Zurückziehung). -/
  | eingestellt
  /-- Antrag zurückgewiesen (§ 12 Abs 1 Z 1). -/
  | zurueckgewiesen
  /-- Nicht untersagt (§ 12 Abs 1 Z 3, Abs 2). -/
  | nichtUntersagt
  /-- Nicht untersagt mit Beschränkungen oder Auflagen (§ 12 Abs 3). -/
  | nichtUntersagtMitAuflagen
  /-- Untersagt. -/
  | untersagt
  deriving DecidableEq, Repr

/-- Der Verfahrensstand einer Anmeldung zum Tag `heute`. -/
structure Stand where
  /-- Der Tag, für den die Frage gestellt wird. -/
  heute : Tag
  /-- Der letzte Tag der Antragsfrist des § 11 (`none`, wenn sie noch nicht läuft). -/
  antragsfristEnde : Option Tag
  /-- Die Amtsparteien haben auf die Stellung eines Prüfungsantrags verzichtet. -/
  verzicht : Bool := false
  /-- Ein Prüfungsantrag ist gestellt worden. -/
  antragGestellt : Bool := false
  /-- Der Ausgang des Prüfungsverfahrens, soweit schon vorhanden. -/
  ausgang : Option Ausgang := none
  /-- Die Entscheidung ist rechtskräftig. -/
  rechtskraeftig : Bool := false
  /-- Die Unternehmer haben sich gegenüber einer Amtspartei zu Beschränkungen oder Auflagen verpflichtet, um einen Prüfungsantrag zu vermeiden (§ 17 Abs 2 Satz 2). -/
  zusage : Bool := false
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 2 KartG: Darf der anmeldebedürftige Zusammenschluss durchgeführt werden? Ohne Prüfungsantrag: nach Verzicht oder nach Ablauf der Antragsfrist (also ab dem Tag
    nach ihrem Ende), sonst verboten. Mit Antrag: nach Einstellung, nach Rechtskraft der Zurückweisung oder Nichtuntersagung; bei Auflagen nur mit diesen; bei Untersagung nicht.
    * @key 20004174/p17/abs1, 20004174/p17/abs2 -/def durchfuehrung (anmeldebeduerftig : Bool) (st : Stand) : Durchfuehrung :=
  if !anmeldebeduerftig then .frei
  else if st.antragGestellt then
    match st.ausgang with
    | none => .verboten
    | some .eingestellt => .frei
    | some .zurueckgewiesen => if st.rechtskraeftig then .frei else .verboten
    | some .nichtUntersagt => if st.rechtskraeftig then .frei else .verboten
    | some .nichtUntersagtMitAuflagen => if st.rechtskraeftig then .nurMitAuflagen else .verboten
    | some .untersagt => .verboten
  else
    let abgelaufen :=
      match st.antragsfristEnde with
      | some e => decide (e < st.heute)
      | none => false
    if st.verzicht || abgelaufen then (if st.zusage then .nurMitAuflagen else .frei) else .verboten

/-- Beispiele zur Antragsfrist (Mittwoch, 6. Jänner 2027 ist ein Feiertag, Heilige Drei Könige; Kalender `AussStrG.Fristen`, `Regel.zpo126`): Anmeldung am Dienstag,
    5. Jänner 2027, vergebührt am selben Tag: vier Wochen enden am Dienstag, 2. Februar 2027. Vergebührung erst am Freitag, 8. Jänner 2027: Frist beginnt am 8. Jänner, Ende Freitag,
    5. Februar 2027. Noch nicht vergebührt: keine Frist. Begehren des Anmelders am 20. Jänner 2027: sechs Wochen, Ende Dienstag, 16. Februar 2027. Begehren nach
    Ablauf der Grundfrist (3. Februar): die Frist bleibt bei vier Wochen. -/
theorem pruefungsfrist_beispiele :
    pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), none, false, none, none⟩ = some (tagNr 2027 2 2) ∧
    pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 8), none, false, none, none⟩ = some (tagNr 2027 2 5) ∧
    pruefungsfristEnde ⟨tagNr 2027 1 5, none, none, false, none, none⟩ = none ∧
    pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), some (tagNr 2027 1 20), false, none, none⟩ = some (tagNr 2027 2 16) ∧
    pruefungsfristEnde ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), some (tagNr 2027 2 3), false, none, none⟩ = some (tagNr 2027 2 2) := by
  decide

/-- Medienzusammenschluss: Empfehlung der KommAustria in der Frist verlängert auf sechs Wochen, die Mitteilung über das Gremium auf acht; bei einem Zusammenschluss, der kein
    Medienzusammenschluss ist, wirken beide nicht. Treffen Begehren (6 Wochen) und Gremium (8 Wochen) zusammen, gelten acht. -/
theorem verlaengerung_medien_beispiele :
    pruefungsfristWochen ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), none, true, some (tagNr 2027 1 20), none⟩ = 6 ∧
    pruefungsfristWochen ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), none, true, none, some (tagNr 2027 1 20)⟩ = 8 ∧
    pruefungsfristWochen ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), none, false, some (tagNr 2027 1 20), some (tagNr 2027 1 20)⟩ = 4 ∧
    pruefungsfristWochen ⟨tagNr 2027 1 5, some (tagNr 2027 1 5), some (tagNr 2027 1 12), true, none, some (tagNr 2027 1 20)⟩ = 8 := by
  decide

/-- Ein Begehren oder eine Mitteilung außerhalb der Grundfrist verlängert nichts: Ist das Ereignis nicht in der Grundfrist, bleibt es bei vier Wochen (hier: Begehren
    ohne Vergebührung hat keine Wirkung, denn die Frist läuft noch nicht). -/
theorem verlaengerung_nur_in_frist (a : Anmeldung) (h : inGrundfrist a a.begehrenAm = false) (h2 : a.medien = false) :
    pruefungsfristWochen a = 4 := by
  simp [pruefungsfristWochen, h, h2]

/-- Die Antragsfrist ist nie kürzer als vier Wochen: Jedes Verlängerungsereignis macht sie nur länger. -/
theorem frist_nie_kuerzer (a : Anmeldung) : 4 ≤ pruefungsfristWochen a := by
  unfold pruefungsfristWochen
  exact Nat.le_max_left _ _

/-- Beispiele zur Entscheidungsfrist (§ 14): Prüfungsantrag am 29. Jänner 2027: Fünf Monate enden am 29. Juni 2027 (Dienstag), mit Begehren am 1. Juni 2027 sechs Monate, Ende am
    29. Juli 2027 (Donnerstag); ein Begehren am 30. Juni (nach den fünf Monaten) wirkt nicht. Die zwei Monate des Kartellobergerichts für Akten, die am 31. Dezember 2026
    einlangen, enden am 28. Februar 2027 (Sonntag), also am Montag, 1. März 2027. Die Äußerungsfrist von 14 Tagen ab der Bekanntmachung am Montag, 4. Jänner 2027 endet am Montag, 18. Jänner 2027. -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfristEnde (tagNr 2027 1 29) none none = tagNr 2027 6 29 ∧
    entscheidungsfristEnde (tagNr 2027 1 29) (some (tagNr 2027 6 1)) none = tagNr 2027 7 29 ∧
    entscheidungsfristEnde (tagNr 2027 1 29) (some (tagNr 2027 6 30)) none = tagNr 2027 6 29 ∧
    untersagungMoeglich (tagNr 2027 1 29) none none (tagNr 2027 6 29) = true ∧
    untersagungMoeglich (tagNr 2027 1 29) none none (tagNr 2027 6 30) = false ∧
    rekursFristEnde (tagNr 2026 12 31) = tagNr 2027 3 1 ∧
    aeusserungsfristEnde (tagNr 2027 1 4) = tagNr 2027 1 18 := by
  decide

/-- Der Untersagungsausgang: Ein anmeldebedürftiger Zusammenschluss, der eine marktbeherrschende Stellung verstärkt, wird untersagt, wenn kein Rechtfertigungsgrund greift und keine Auflagen genügen;
    mit einem Rechtfertigungsgrund (Z 1 bis 3) oder Auflagen nicht untersagt; ohne anmeldebedürftigen Zusammenschluss wird der Antrag zurückgewiesen; die Medienvielfalt rechtfertigt nur
    § 12 Abs 2 Z 2. Jeder Ausgang kommt vor. -/
theorem entscheide_beispiele :
    entscheide ⟨true, true, false, false, false, false, false, false⟩ = .untersagung ∧
    entscheide ⟨true, true, false, false, false, false, true, false⟩ = .nichtUntersagt ∧
    entscheide ⟨true, true, false, false, false, false, false, true⟩ = .nichtUntersagtMitAuflagen ∧
    entscheide ⟨true, false, false, false, false, false, false, false⟩ = .nichtUntersagt ∧
    entscheide ⟨false, true, true, false, false, false, false, false⟩ = .zurueckweisung ∧
    entscheide ⟨true, false, false, true, true, false, false, false⟩ = .untersagung ∧
    entscheide ⟨true, false, false, true, false, true, false, false⟩ = .nichtUntersagt := by
  decide

/-- Rechtfertigungsgründe ändern nichts, wenn nur die Medienvielfalt betroffen ist, außer § 12 Abs 2 Z 2: Z 1 und Z 3 helfen nicht (§ 13 Abs 1 Satz 2). -/
theorem medienvielfalt_nur_z2 (p : Pruefung) (h : p.anmeldebeduerftig = true) (hm : p.medienBeeintraechtigt = true) (h2 : p.wettbewerbsfaehigkeit = false)
    (h3 : p.mitAuflagen = false) : entscheide p = .untersagung := by
  simp [entscheide, untersagungsgrund, h, hm, h2, h3]

/-- Zurückgewiesen wird genau dann, wenn kein anmeldebedürftiger Zusammenschluss vorliegt (§ 12 Abs 1 Z 1). -/
theorem zurueckweisung_genau_wenn (p : Pruefung) : entscheide p = .zurueckweisung ↔ p.anmeldebeduerftig = false := by
  unfold entscheide
  cases h : p.anmeldebeduerftig <;> simp
  split <;> split <;> simp

/-- Beispiele zum Durchführungsverbot (§ 17): Anmeldung, Fristende am 2. Februar 2027. Am 2. Februar noch verboten, am 3. Februar frei (kein Antrag). Mit Verzicht schon früher. Mit Antrag ohne
    Ausgang verboten, nach Einstellung frei; nach Nichtuntersagung nur mit Rechtskraft, bei Auflagen nur mit diesen; nach Untersagung nicht. Ohne Anmeldebedürftigkeit gibt es kein Verbot. -/
theorem durchfuehrung_beispiele :
    durchfuehrung true ⟨tagNr 2027 2 2, some (tagNr 2027 2 2), false, false, none, false, false⟩ = .verboten ∧
    durchfuehrung true ⟨tagNr 2027 2 3, some (tagNr 2027 2 2), false, false, none, false, false⟩ = .frei ∧
    durchfuehrung true ⟨tagNr 2027 1 15, some (tagNr 2027 2 2), true, false, none, false, false⟩ = .frei ∧
    durchfuehrung true ⟨tagNr 2027 2 3, none, false, false, none, false, false⟩ = .verboten ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, none, false, false⟩ = .verboten ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .eingestellt, false, false⟩ = .frei ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .nichtUntersagt, false, false⟩ = .verboten ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .nichtUntersagt, true, false⟩ = .frei ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .nichtUntersagtMitAuflagen, true, false⟩ = .nurMitAuflagen ∧
    durchfuehrung true ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .untersagt, true, false⟩ = .verboten ∧
    durchfuehrung true ⟨tagNr 2027 2 3, some (tagNr 2027 2 2), false, false, none, false, true⟩ = .nurMitAuflagen ∧
    durchfuehrung false ⟨tagNr 2027 1 6, none, false, false, none, false, false⟩ = .frei := by
  decide

/-- Prüfungsantrag am 29. Jänner 2027, Fristende am 29. Juni: Hat das Gericht bis dahin nicht entschieden, stellt es das Verfahren ab 30. Juni ein. Werden alle Anträge zurückgezogen, stellt es sofort ein. -/
theorem kartg_einstellung :
    einzustellen (tagNr 2027 1 29) none none false false (tagNr 2027 6 29) = false ∧ einzustellen (tagNr 2027 1 29) none none false false (tagNr 2027 6 30) = true ∧ einzustellen (tagNr 2027 1 29) none none false true (tagNr 2027 6 30) = false ∧ einzustellen (tagNr 2027 1 29) none none true false (tagNr 2027 3 1) = true := by
  decide

/-- Endet die Antragsfrist am 2. Februar 2027, können die Amtsparteien an diesem Tag noch verzichten, am 3. Februar nicht mehr. -/
theorem kartg_verzicht :
    verzichtMoeglich (some (tagNr 2027 2 2)) (tagNr 2027 2 2) = true ∧ verzichtMoeglich (some (tagNr 2027 2 2)) (tagNr 2027 2 3) = false ∧ verzichtMoeglich none (tagNr 2027 2 3) = true := by
  decide

/-- § 17 Abs 1 und 2 KartG: Widerspricht der Vollzug in diesem Verfahrensstand dem Durchführungsverbot? `mitAuflagen`: Er hält die Beschränkungen und Auflagen ein. -/
def Stand.widerspricht (st : Stand) (anmeldebeduerftig mitAuflagen : Bool) : Bool :=
  match durchfuehrung anmeldebeduerftig st with
  | .frei => false
  | .nurMitAuflagen => !mitAuflagen
  | .verboten => true

/-- § 17 Abs 3 KartG: Ist ein Vertrag heute unwirksam? Nur, soweit er dem Durchführungsverbot widerspricht. `vollzug`: der Verfahrensstand an dem Tag, an dem der Vertrag den Zusammenschluss durchführt. `heute`: der Verfahrensstand an dem Tag, für den
    gefragt wird. `vollzieht`: Dieser Teil des Vertrags führt den Zusammenschluss durch. `offen`: Das Verbot ist inzwischen weggefallen; ob der Vertrag dadurch gültig wird, sagt das Gesetz nicht. `none`: `heute` liegt vor dem Vollzug.
    * @key 20004174/p17/abs3 -/
def vertragUnwirksam (anmeldebeduerftig vollzieht mitAuflagen : Bool) (vollzug heute : Stand) : Option Wertung :=
  if heute.heute < vollzug.heute then none
  else if !(vollzieht && vollzug.widerspricht anmeldebeduerftig mitAuflagen) then some .nein
  else some (if heute.widerspricht anmeldebeduerftig mitAuflagen then .ja else .offen)

/-- Die Antragsfrist endet am 2. Februar 2027. Werden die Anteile schon an diesem Tag übertragen, ist die Übertragung unwirksam. Ob sie am 3. Februar gültig wird, weil kein Prüfungsantrag gestellt wurde, ist offen. Eine Übertragung am 3. Februar ist gültig.
    Der Teil des Vertrags, der nichts vollzieht, bleibt gültig. Eine Übertragung, die Auflagen nicht einhält, ist auch nach der Entscheidung unwirksam. -/
theorem kartg_vertrag_unwirksam :
    let am2 : Stand := ⟨tagNr 2027 2 2, some (tagNr 2027 2 2), false, false, none, false, false⟩
    let am3 : Stand := ⟨tagNr 2027 2 3, some (tagNr 2027 2 2), false, false, none, false, false⟩
    let auflagen : Stand := ⟨tagNr 2027 2 10, some (tagNr 2027 2 2), false, true, some .nichtUntersagtMitAuflagen, true, false⟩
    vertragUnwirksam true true true am2 am2 = some .ja ∧ vertragUnwirksam true true true am2 am3 = some .offen ∧ vertragUnwirksam true true true am3 am3 = some .nein ∧ vertragUnwirksam true true true am3 am2 = none ∧ vertragUnwirksam true false true am2 am2 = some .nein ∧
    vertragUnwirksam true true false auflagen auflagen = some .ja ∧ vertragUnwirksam true true true auflagen auflagen = some .nein ∧ vertragUnwirksam true true false am2 auflagen = some .ja ∧ vertragUnwirksam true true true am2 auflagen = some .offen ∧ vertragUnwirksam false true false am2 am2 = some .nein := by
  decide

/-- Eine untersagte Durchführung kann nie erlaubt werden: Nach Untersagung ist die Durchführung in jedem Verfahrensstand mit Antrag verboten. -/
theorem untersagt_verboten (st : Stand) (h1 : st.antragGestellt = true) (h2 : st.ausgang = some .untersagt) :
    durchfuehrung true st = .verboten := by
  simp [durchfuehrung, h1, h2]

/-- Die Durchführung mit Auflagen: Wurde nicht untersagt, aber mit Auflagen verbunden, ist die Durchführung erst bei Rechtskraft und dann nur mit den Auflagen erlaubt. -/
theorem durchfuehrung_mit_auflagen (st : Stand) (h1 : st.antragGestellt = true) (h2 : st.ausgang = some .nichtUntersagtMitAuflagen) (h3 : st.rechtskraeftig = true) :
    durchfuehrung true st = .nurMitAuflagen := by
  simp [durchfuehrung, h1, h2, h3]

end AustrianLawLean.KartG.Pruefverfahren
