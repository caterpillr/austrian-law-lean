import AustrianLawLean.SPG.Betretungsverbot

/-!
# Einstweilige Verfügungen zum Schutz vor Gewalt (§§ 382b bis 382e, 382f Abs 4 EO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. EO § 382b (`NOR40233896`), § 382c
(`NOR40233899`), § 382d (`NOR40233901`), § 382e (`NOR40233916`), § 382f (`NOR40238965`).
Gesetzesnummer der Exekutionsordnung: 10001700.

Zitate:
* **§ 382b EO:** „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen
  Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich
  beeinträchtigendes Verhalten das weitere Zusammenleben unzumutbar macht, auf deren Antrag 1. das
  Verlassen der Wohnung und deren unmittelbarer Umgebung aufzutragen und 2. die Rückkehr in die
  Wohnung und deren unmittelbare Umgebung zu verbieten, wenn die Wohnung der Befriedigung des
  dringenden Wohnbedürfnisses des Antragstellers dient.“
* **§ 382c EO:** „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen
  Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich
  beeinträchtigendes Verhalten das weitere Zusammentreffen unzumutbar macht, auf deren Antrag 1. den
  Aufenthalt an bestimmt zu bezeichnenden Orten zu verbieten, 2. aufzutragen, das Zusammentreffen
  sowie die Kontaktaufnahme mit dem Antragsteller zu vermeiden und 3. zu verbieten, sich dem
  Antragsteller oder bestimmt zu bezeichnenden Orten in einem bestimmten Umkreis anzunähern, soweit
  dem nicht schwerwiegende Interessen des Antragsgegners zuwiderlaufen.“
* **§ 382d EO** (Auszug): „Der Anspruch auf Unterlassung von Eingriffen in die Privatsphäre kann
  insbesondere durch folgende Mittel gesichert werden: 1. Verbot persönlicher Kontaktaufnahme sowie
  Verbot der Verfolgung der gefährdeten Partei, 2. Verbot brieflicher, telefonischer oder sonstiger
  Kontaktaufnahme, 3. Verbot des Aufenthalts an bestimmt zu bezeichnenden Orten, 4. Verbot der
  Weitergabe und Verbreitung von personenbezogenen Daten und Lichtbildern der gefährdeten Partei, […]
  8. Verbot, sich der gefährdeten Partei oder bestimmt zu bezeichnenden Orten in einem bestimmten
  Umkreis anzunähern.“ (Z 5 bis 7: Bestellungen unter fremden Daten, Veranlassung Dritter,
  Verbreiten höchstpersönlicher Tatsachen und Bildaufnahmen.)
* **§ 382e Abs 1 und 2 EO:** „Eine einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen kann
  längstens für sechs Monate angeordnet werden. (2) Eine einstweilige Verfügung zum allgemeinen Schutz
  vor Gewalt oder zum Schutz vor Eingriffen in die Privatsphäre kann längstens für ein Jahr angeordnet
  werden. Gleiches gilt für eine Verlängerung der einstweiligen Verfügung nach Zuwiderhandeln durch den
  Antragsgegner.“
* **§ 382e Abs 4 EO:** „Verfahren in der Hauptsache im Sinn des § 391 Abs. 2 sind bei einstweiligen
  Verfügungen nach § 382b und bei einer mit dieser gemeinsam erlassenen einstweiligen Verfügung nach
  § 382c Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe, Verfahren über die
  Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse und Verfahren zur Klärung
  der Benützungsberechtigung an der Wohnung.“
* **§ 382f Abs 4 EO:** „Das Gericht kann in Verfahren nach den §§ 382b und 382c einem Antragsgegner,
  der noch nicht an einer Gewaltpräventionsberatung nach § 38a Abs. 8 SPG teilgenommen hat, auf
  Antrag der gefährdeten Partei oder von Amts wegen auftragen, binnen fünf Tagen ab Erlassung einer
  einstweiligen Verfügung eine Beratungsstelle für Gewaltprävention (Abs. 6) zur Vereinbarung einer
  Beratung zu kontaktieren und aktiv an einer Beratung zur Gewaltprävention teilzunehmen. Die Beratung
  hat längstens innerhalb von 14 Tagen ab Kontaktaufnahme erstmals stattzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "EO §382b" --gericht Justiz` (50 Treffer, die ersten zehn gesichtet).
* **OGH RS0110446** (ECLI:AT:OGH0002:1998:RS0110446): „Maßgeblich für die Beurteilung der
  Unzumutbarkeit eines weiteren Zusammenlebens nach § 382b EO sind Ausmaß, Häufigkeit und Intensität
  der bereits - auch schon länger zurückliegenden - angedrohten oder gar verwirklichten Angriffe sowie
  bei - ernst gemeinten und als solche verstandenen - Drohungen die Wahrscheinlichkeit deren
  Ausführung.“ Die Unzumutbarkeit bleibt deshalb ein Parameter des Modells.
* **OGH RS0121302** (ECLI:AT:OGH0002:2006:RS0121302): „Die mit einem Scheidungsverfahren
  üblicherweise verbundene nervliche Belastung ist noch keine erhebliche Beeinträchtigung der
  psychischen Gesundheit.“
* **OGH RS0124434** (ECLI:AT:OGH0002:2008:RS0124434): Die Erlassung setzt „die Bescheinigung eines
  konkreten Verhaltens des Antragsgegners“ voraus, das Gewaltanwendung im weiteren Sinn beinhaltet;
  „die Bescheinigung des bloßen Verdachts“ genügt nicht.

## Befunde

* **Drei Arten, zwei Höchstdauern (`wohnung_halb_so_lang_wie_allgemein`):** Die
  einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen (§ 382b) darf längstens sechs Monate
  dauern, die zum allgemeinen Schutz (§ 382c) und zum Schutz der Privatsphäre (§ 382d) längstens ein
  Jahr. Für eine Verlängerung nach Zuwiderhandeln nennt das Gesetz nur die Jahresgrenze für §§ 382c
  und 382d (`verlaengerung_nur_382c_382d`).
* **Wohnbedürfnis nur bei § 382b (`allgemeiner_schutz_ohne_wohnbeduerfnis`):** Der Auftrag, die Wohnung
  zu verlassen, setzt voraus, dass sie dem dringenden Wohnbedürfnis des Antragstellers dient; der
  allgemeine Schutz (§ 382c) nicht.
* **Nie ohne Antrag und Verhalten (`kann_382b_braucht_antrag`, `kann_382b_braucht_verhalten`).**
* **Fünf Tage für den Kontakt, gleich gerechnet wie beim Betretungsverbot (`beratungsfristen_wie_spg`):**
  Der gerichtliche Auftrag zur Gewaltpräventionsberatung nach § 382f Abs 4 EO nennt dieselbe Frist zur
  Kontaktaufnahme wie § 38a Abs 8 SPG (fünf Tage); das Modell rechnet beide gleich (`t + 5`, ohne
  Verschiebung auf einen Werktag); `kontaktfristEnde` ist also nur das **rechnerische** Fristende.
  Für das gerichtliche Verfahren gilt nicht § 38a Abs 12 SPG, sondern nach § 78 Abs 1 EO („Soweit in
  diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die
  Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden“) die ZPO: Bei einer nach Tagen
  bestimmten Frist wird der Tag der Erlassung nicht mitgerechnet (§ 125 Abs 1 ZPO; das Modell rechnet
  so), und „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der
  nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen“ (§ 126
  Abs 2 ZPO). Abs 1 derselben Bestimmung nennt die Fristen, für die das gilt: „Der Beginn und Lauf von
  gesetzlichen und richterlichen Fristen werden durch Samstage, Sonntage, Feiertage oder den Karfreitag
  nicht behindert“ (`NOR40138482`, Abfrage am 6. Dezember 2026); eine vom Gericht gesetzte Frist ist dem
  Wortlaut nach eine richterliche. Nach dem Wortlaut verschiebt sich das Fristende am Samstag also auf den
  Montag (**Anwendung**, keine Entscheidung zu § 382f Abs 4 EO und keine zur Frage, ob § 126 ZPO auch für
  diese vom Gericht aufgetragene Handlung gilt, die keine Prozesshandlung im engen Sinn ist; die RIS-
  Rechtssätze zu § 126 ZPO, Abfrage `ZPO §126`, behandeln andere Fristen; für eine
  Handlung vor Fristablauf sähe auch Art 5 des Europäischen Übereinkommens über die Berechnung von
  Fristen, BGBl. Nr. 254/1983, die Verschiebung vor). Die Gleichsetzung mit dem Betretungsverbot
  (ohne Verschiebung) ist demnach nur für das rechnerische Ende richtig. Die 14-Tage-Frist bis zur
  ersten Beratung (§ 382f Abs 4 Satz 2) ist hier nicht modelliert.

  **Issue #16, teilweise (Stand 9. 12. 2026):** Die Materialien zu Abs 4 (Erläuterungen, 1102 der
  Beilagen XXVII. GP, www.parlament.gv.at/dokument/XXVII/I/1102/fnameorig_1002362.html, Zu Z 1 und 2
  §§ 382f und 503 EO) nennen die Frist so: „Der Auftrag des Gerichts geht dahin, dass der Antragsgegner
  binnen fünf Tagen ab Erlassung der einstweiligen Verfügung eine Beratungsstelle zur Gewaltprävention
  zwecks Vereinbarung einer Beratung kontaktieren und dann aktiv an einer Beratung teilnehmen muss. Die
  Beratung selbst hat – so wie die Beratung nach § 38a des Sicherheitspolzeigesetzes – binnen 14 Tagen
  zu beginnen. Mit diesen vergleichsweise knappen Fristen soll sichergestellt werden, dass die Beratung
  als präventive Maßnahme zeitnah zum Anlass […] in die Wege geleitet und durchgeführt wird.“ Die
  Materialien sagen nichts zu Wochenenden und Feiertagen; sie zeigen nur, dass die Frist dem Muster des
  § 38a Abs 8 SPG folgt (Zweck: Zeitnähe) und eine vom Gericht aufgetragene Frist ist. Das spricht
  weder für noch gegen die Anwendung des § 126 Abs 2 ZPO; die Frage bleibt offen. Die Auszählung ist
  `kontaktfristNachZpo` (Lesart, Anwendung des § 126 Abs 2 ZPO, bei Wochenenden und Feiertagen), `kontaktfristEnde` bleibt das
  rechnerische Ende. Abgefragt (Issue #16, Stand 9. 12. 2026): RIS-OGD Justiz, Suchwort
  „Gewaltpräventionsberatung“ (0 Treffer), `ris.py judikatur "ZPO §126" --gericht Justiz` (keine
  Entscheidung zu gerichtlich aufgetragenen Handlungsfristen nach § 382f EO), VwGH, Suchwort
  „Gewaltpräventionsberatung“ (3 Rechtssätze, keine zur Kontaktfrist); Landesverwaltungsgerichte nur zur
  Parallelnorm § 38a Abs 8 SPG (Analogie, nicht bindend, nicht gelesen). Ob statt § 126 ZPO
  § 903 ABGB heranzuziehen wäre, wurde nicht geprüft.

## Nicht modelliert

* Die Unzumutbarkeit des Zusammenlebens oder Zusammentreffens, die Erheblichkeit der Beeinträchtigung
  der psychischen Gesundheit und die Frage, wann Interessen des Antragsgegners „schwerwiegend“ sind
  (Parameter); Bescheinigung (§ 389 EO), Gefahrenbescheinigung und Sicherungszweck.
* Der Eingriff in die Privatsphäre nach § 382d als Voraussetzung (Anspruch auf Unterlassung): nur die
  Mittel sind aufgezählt.
* Die zusätzliche Befristung mit dem Abschluss des Hauptverfahrens (§ 382e Abs 3: das Verhältnis zur
  Höchstdauer ist nicht abschließend geklärt; die Rechtsprechung RS0116471 zu früherem Wortlaut wird
  nicht übernommen) und die Klagefrist (§ 391 EO).
* Das Verfahren (§ 382f Abs 1 bis 3, 5, 6: Vertretung durch Opferschutzeinrichtung, Absehen von der
  Anhörung, Zustellung), die Abgabestelle (§ 382g), die Verständigungen (§ 382h), das Zusammenspiel mit
  § 382a (Mietrecht) und die Wirkung der Zuwiderhandlung (§ 382i und folgende).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EO.Gewaltschutz

/-- Das Verhalten des Antragsgegners nach §§ 382b, 382c EO (jede Alternative genügt). -/
structure Verhalten where
  /-- Ein körperlicher Angriff. -/
  koerperlicherAngriff : Bool := false
  /-- Eine Drohung mit einem körperlichen Angriff. -/
  drohung : Bool := false
  /-- Ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten (Parameter). -/
  psychischBeeintraechtigend : Bool := false
  deriving DecidableEq, Repr

/-- Eines der drei Verhaltensmerkmale liegt vor. -/
def Verhalten.genuegt (v : Verhalten) : Bool :=
  v.koerperlicherAngriff || v.drohung || v.psychischBeeintraechtigend

/-- Die Lage für einen Antrag nach §§ 382b, 382c EO. Unbestimmte Begriffe sind Parameter. -/
structure Lage where
  /-- Das Verhalten. -/
  verhalten : Verhalten
  /-- Das weitere Zusammenleben ist unzumutbar (§ 382b; Parameter, siehe OGH RS0110446). -/
  zusammenlebenUnzumutbar : Bool := false
  /-- Das weitere Zusammentreffen ist unzumutbar (§ 382c; Parameter). Achtung, Default `false`: ohne
      ausdrückliche Angabe ist § 382c nicht erfüllt. -/
  zusammentreffenUnzumutbar : Bool := false
  /-- Die Wohnung dient der Befriedigung des dringenden Wohnbedürfnisses des Antragstellers. -/
  dringendesWohnbeduerfnis : Bool := false
  /-- Ein Antrag liegt vor. -/
  antrag : Bool := true
  /-- Dem begehrten Mittel laufen schwerwiegende Interessen des Antragsgegners zuwider (§ 382c). -/
  schwerwiegendeInteressenGegenMittel : Bool := false
  deriving DecidableEq, Repr

/-- § 382b EO: Auftrag zum Verlassen der Wohnung und Rückkehrverbot. -/
def kann382b (l : Lage) : Bool :=
  l.antrag && l.verhalten.genuegt && l.zusammenlebenUnzumutbar && l.dringendesWohnbeduerfnis

/-- § 382c EO: Aufenthaltsverbot, Kontaktvermeidung und Annäherungsverbot (soweit nicht schwerwiegende
    Interessen des Antragsgegners zuwiderlaufen). -/
def kann382c (l : Lage) : Bool :=
  l.antrag && l.verhalten.genuegt && l.zusammentreffenUnzumutbar
    && !l.schwerwiegendeInteressenGegenMittel

/-- Die Art der einstweiligen Verfügung. -/
inductive Art where
  /-- § 382b: Schutz vor Gewalt in Wohnungen. -/
  | wohnung
  /-- § 382c: allgemeiner Schutz vor Gewalt. -/
  | allgemein
  /-- § 382d: Schutz vor Eingriffen in die Privatsphäre. -/
  | privatsphaere
  deriving DecidableEq, Repr

/-- § 382e Abs 1 und 2 EO: Höchstdauer in Monaten (sechs Monate, sonst ein Jahr). -/
def hoechstdauerMonate : Art → Nat
  | .wohnung => 6
  | .allgemein => 12
  | .privatsphaere => 12

/-- § 382e Abs 2 Satz 2 EO: Höchstdauer in Monaten einer Verlängerung nach Zuwiderhandeln durch den
    Antragsgegner. `none`: das Gesetz regelt für § 382b keine Verlängerung nach Zuwiderhandeln. -/
def verlaengerungNachZuwiderhandeln : Art → Option Nat
  | .wohnung => none
  | .allgemein => some 12
  | .privatsphaere => some 12

/-- § 382e Abs 1 und 2 EO: Ist die angeordnete Dauer zulässig? -/
def dauerZulaessig (a : Art) (monate : Nat) : Bool := decide (monate ≤ hoechstdauerMonate a)

/-- Verfahren in der Hauptsache (§ 382e Abs 4 EO, § 391 Abs 2 EO). -/
inductive Hauptsache where
  /-- Scheidung, Aufhebung oder Nichtigerklärung der Ehe. -/
  | scheidung
  /-- Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse. -/
  | aufteilung
  /-- Klärung der Benützungsberechtigung an der Wohnung. -/
  | benuetzungsberechtigung
  /-- Ein anderes Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 382e Abs 4 EO: Ist das Verfahren ein Hauptverfahren zur einstweiligen Verfügung nach § 382b? -/
def istHauptsache382b : Hauptsache → Bool
  | .scheidung => true
  | .aufteilung => true
  | .benuetzungsberechtigung => true
  | .sonstiges => false

/-- Die acht Mittel nach § 382d EO. -/
inductive Mittel382d where
  /-- Z 1: persönliche Kontaktaufnahme und Verfolgung. -/ | persoenlicheKontaktaufnahme
  /-- Z 2: briefliche, telefonische oder sonstige Kontaktaufnahme. -/ | sonstigeKontaktaufnahme
  /-- Z 3: Aufenthalt an bestimmten Orten. -/ | aufenthalt
  /-- Z 4: Weitergabe personenbezogener Daten und Lichtbilder. -/ | datenWeitergabe
  /-- Z 5: Bestellungen unter Verwendung der Daten. -/ | bestellungen
  /-- Z 6: Dritte zur Kontaktaufnahme veranlassen. -/ | dritteVeranlassen
  /-- Z 7: Tatsachen oder Bildaufnahmen des höchstpersönlichen Lebensbereichs wahrnehmbar machen. -/
  | hoechstpersoenlicheTatsachen
  /-- Z 8: Annäherung in einem bestimmten Umkreis. -/ | annaeherung
  deriving DecidableEq, Repr

/-- Alle Mittel nach § 382d EO. -/
def alleMittel382d : List Mittel382d :=
  [.persoenlicheKontaktaufnahme, .sonstigeKontaktaufnahme, .aufenthalt, .datenWeitergabe, .bestellungen,
   .dritteVeranlassen, .hoechstpersoenlicheTatsachen, .annaeherung]

/-- § 382f Abs 4 EO: Das Gericht kann die Gewaltpräventionsberatung nur dem Antragsgegner auftragen,
    der noch nicht daran teilgenommen hat. -/
def beratungAuftragbar (schonTeilgenommen : Bool) : Bool := !schonTeilgenommen

/-- § 382f Abs 4 EO: Ende der Frist zur Kontaktaufnahme: fünf Tage ab Erlassung. Rechnerisches
    Fristende ohne Verschiebung auf einen Werktag (wie nach § 38a Abs 12 SPG); im gerichtlichen
    Verfahren käme nach § 78 Abs 1 EO iVm § 126 Abs 2 ZPO bei einem Fristende am Samstag, Sonntag oder
    Feiertag die Verschiebung hinzu (siehe Befunde). -/
def kontaktfristEnde (erlassung : AVG.Fristen.Tag) : Nat := erlassung + 5

/-- Lesart (Anwendung des § 126 Abs 2 ZPO über § 78 Abs 1 EO, keine Entscheidung dazu): Fällt das
    rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet die Frist am nächsten
    Tag, der keiner dieser Tage ist. Der Kalender ist ein Parameter (`AVG.Fristen.Kalender`). Achtung: Der Kalender des AVG
    enthält auch den 24. Dezember (§ 33 Abs 2 AVG), den § 126 Abs 2 ZPO nicht nennt; für ein rechnerisches
    Ende am 24. Dezember ist ein Kalender ohne diesen Tag zu übergeben. Im Beispiel unten spielt das keine Rolle. -/
def kontaktfristNachZpo (k : AVG.Fristen.Kalender) (erlassung : AVG.Fristen.Tag) : Nat :=
  AVG.Fristen.fristEndeTage k erlassung 5

/-- Das Beispiel aus Issue #16: Erlassung Montag 7. 12. 2026; rechnerisches Ende Samstag 12. 12. Ein
    Anruf bei der Beratungsstelle am Montag 14. 12. ist nach dem rechnerischen Ende verspätet, nach der
    Lesart des § 126 Abs 2 ZPO rechtzeitig; am Dienstag 15. 12. ist er nach beiden verspätet. -/
example :
    let e := AVG.Fristen.tagNr 2026 12 7
    let anruf := AVG.Fristen.tagNr 2026 12 14
    AVG.Fristen.wtNr (kontaktfristEnde e) = 5 ∧
    decide (anruf ≤ kontaktfristEnde e) = false ∧
    kontaktfristNachZpo AVG.Fristen.kalender2026 e = anruf ∧
    decide (anruf ≤ kontaktfristNachZpo AVG.Fristen.kalender2026 e) = true ∧
    decide (anruf + 1 ≤ kontaktfristNachZpo AVG.Fristen.kalender2026 e) = false := by
  decide

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := true,
               dringendesWohnbeduerfnis := true } = true ∧
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := true } = false ∧
    kann382b { verhalten := {}, zusammenlebenUnzumutbar := true, dringendesWohnbeduerfnis := true }
      = false ∧
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := true } = true ∧
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := true,
               schwerwiegendeInteressenGegenMittel := true } = false ∧
    dauerZulaessig .wohnung 6 = true ∧ dauerZulaessig .wohnung 7 = false ∧
    dauerZulaessig .allgemein 12 = true ∧ dauerZulaessig .privatsphaere 13 = false ∧
    istHauptsache382b .scheidung = true ∧ istHauptsache382b .sonstiges = false ∧
    beratungAuftragbar false = true ∧ beratungAuftragbar true = false := by
  decide

/-- Befund: § 382b setzt einen Antrag voraus. -/
theorem kann_382b_braucht_antrag (l : Lage) (h : kann382b l = true) : l.antrag = true := by
  simp [kann382b] at h
  exact h.1.1.1

/-- Befund: § 382b setzt ein Verhalten nach dem Gesetz voraus (körperlicher Angriff, Drohung oder
    erhebliche psychische Beeinträchtigung). -/
theorem kann_382b_braucht_verhalten (l : Lage) (h : kann382b l = true) : l.verhalten.genuegt = true := by
  simp [kann382b] at h
  exact h.1.1.2

/-- Befund: Der allgemeine Schutz nach § 382c setzt kein dringendes Wohnbedürfnis voraus: dieselbe
    Lage, die nach § 382b nicht genügt, kann nach § 382c genügen. -/
theorem allgemeiner_schutz_ohne_wohnbeduerfnis :
    ∃ l : Lage, kann382b l = false ∧ kann382c l = true :=
  ⟨{ verhalten := { drohung := true }, zusammenlebenUnzumutbar := true,
     zusammentreffenUnzumutbar := true }, by decide⟩

/-- Befund: Die Höchstdauer der Verfügung zum Schutz vor Gewalt in Wohnungen ist halb so lang wie die
    des allgemeinen Schutzes und des Schutzes der Privatsphäre. -/
theorem wohnung_halb_so_lang_wie_allgemein :
    2 * hoechstdauerMonate .wohnung = hoechstdauerMonate .allgemein ∧
    hoechstdauerMonate .allgemein = hoechstdauerMonate .privatsphaere := by
  decide

/-- Befund: Jede zulässige Dauer nach § 382b ist auch nach § 382c und § 382d zulässig. -/
theorem zulaessig_wohnung_dann_auch_sonst (m : Nat) (h : dauerZulaessig .wohnung m = true) :
    dauerZulaessig .allgemein m = true ∧ dauerZulaessig .privatsphaere m = true := by
  have h' : m ≤ 6 := of_decide_eq_true h
  exact ⟨decide_eq_true (by show m ≤ 12; omega), decide_eq_true (by show m ≤ 12; omega)⟩

/-- Befund: Eine Verlängerung nach Zuwiderhandeln regelt das Gesetz nur für §§ 382c und 382d. -/
theorem verlaengerung_nur_382c_382d :
    verlaengerungNachZuwiderhandeln .wohnung = none ∧
    verlaengerungNachZuwiderhandeln .allgemein = some 12 ∧
    verlaengerungNachZuwiderhandeln .privatsphaere = some 12 := by
  decide

/-- Befund: Es gibt acht Mittel nach § 382d. -/
theorem acht_mittel_382d : alleMittel382d.length = 8 := by decide

/-- Befund: Der gerichtliche Auftrag zur Gewaltpräventionsberatung nennt dieselbe Frist zur
    Kontaktaufnahme (fünf Tage) wie das Betretungs- und Annäherungsverbot nach § 38a Abs 8 SPG, und das
    Modell rechnet sie gleich (`t + 5`). Die Verschiebung auf den nächsten Werktag nach § 126 Abs 2 ZPO ist
    hier nicht modelliert (siehe Befunde); die 14 Tage bis zur ersten Beratung sind nicht modelliert. -/
theorem beratungsfristen_wie_spg (t : AVG.Fristen.Tag) :
    kontaktfristEnde t = SPG.Betretungsverbot.kontaktfristEnde t := rfl

end AustrianLawLean.EO.Gewaltschutz
