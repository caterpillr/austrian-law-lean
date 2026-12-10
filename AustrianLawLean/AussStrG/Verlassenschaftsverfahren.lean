import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.ABGB.TestamentVermaechtnis

/-!
# Verlassenschaftsverfahren (§§ 143, 145, 153, 154, 157, 158, 161, 164, 165, 177, 178 AußStrG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. AußStrG § 143 (`NOR40173146`), § 145
(`NOR40173147`), § 153 (`NOR40173153`), § 154 (`NOR40214097`), § 157 (`NOR40204947`), § 158
(`NOR40173157`), § 161 (`NOR40046789`), § 164 (`NOR40046792`), § 165 (`NOR40173168`), § 177
(`NOR40046805`), § 178 (`NOR40263294`).

Zitate:
* **§ 143 Abs 1 AußStrG:** „Das Verlassenschaftsverfahren ist von Amts wegen einzuleiten, sobald ein
  Todesfall durch eine öffentliche Urkunde oder sonst auf unzweifelhafte Weise bekannt wird.“
* **§ 143 Abs 2 Satz 1 AußStrG** (gekürzt): „Befindet sich die Verlassenschaft ausschließlich im
  Ausland oder besteht für bewegliches Vermögen im Inland die Abhandlungszuständigkeit nach Art. 10
  Abs. 2 oder Art. 11 der Verordnung (EU) Nr. 650/2012 […], so ist die Abhandlung nur auf Antrag einer
  Partei einzuleiten, die ihre Erbenstellung bescheinigt.“
* **§ 145 Abs 1 AußStrG:** „Der Gerichtskommissär (§ 2 GKoärG) hat die Todesfallaufnahme zu errichten.“
  **Abs 2** (Stichworte): Z 1 Angaben zur Person und zur Zuständigkeit, Z 2 „das hinterlassene Vermögen
  samt Rechten und Verbindlichkeiten“, Z 3 „die Begräbniskosten und die Person, die sie allenfalls
  vorgestreckt hat“, Z 4 „die Urkunden über letztwillige Anordnungen (Testamente, sonstige
  letztwillige Verfügungen) und deren Widerruf“, Erb- und Pflichtteilsverträge und -verzichte sowie
  „den Vor- und Familiennamen und die Anschrift der Zeugen mündlicher letztwilliger Verfügungen“, Z 5
  die gesetzlichen und die auf Grund einer letztwilligen Verfügung berufenen Erben, Z 6 diejenigen,
  deren gesetzlicher Vertreter der Verstorbene war.
* **§ 153 Abs 1 AußStrG:** „Sind Aktiven der Verlassenschaft nicht vorhanden oder übersteigen sie nicht
  den Wert von 5 000 Euro oder tritt die Rechtsnachfolge nach dem maßgebenden Recht von Gesetzes wegen
  ein und sind keine Eintragungen in die öffentlichen Bücher erforderlich, so unterbleibt die
  Abhandlung, wenn kein Antrag auf Fortsetzung des Verlassenschaftsverfahrens gestellt wird. Einer
  Verständigung bedarf es nicht.“
* **§ 153 Abs 2 AußStrG:** „Ist auf die Rechtsnachfolge von Todes wegen österreichisches Recht
  anzuwenden, so hat das Gericht auf Antrag denjenigen, deren Anspruch nach der Aktenlage bescheinigt
  ist, die Ermächtigung zu erteilen, das Verlassenschaftsvermögen ganz oder zu bestimmten Teilen zu
  übernehmen, dazu gehörende Rechte geltend zu machen oder aufzugeben, über erhaltene Leistungen
  rechtswirksam zu quittieren und Löschungserklärungen auszustellen.“
* **§ 154 Abs 1 AußStrG:** „Ist auf die Rechtsnachfolge von Todes wegen österreichisches Recht
  anzuwenden, so hat das Gericht die Aktiven einer überschuldeten Verlassenschaft auf Antrag den
  Gläubigern zu überlassen, wenn nicht schon eine unbedingte Erbantrittserklärung oder ein Antrag auf
  Überlassung als erblos vorliegt und kein Verlassenschaftsinsolvenzverfahren eröffnet wurde.“
* **§ 154 Abs 2 AußStrG:** „Das Vermögen ist zu verteilen: 1. zunächst in sinngemäßer Anwendung der
  §§ 46 und 47 IO; 2. sodann an den gesetzlichen Vertreter des Verstorbenen, soweit ihm beschlussmäßig
  Beträge zuerkannt wurden; 3. schließlich an alle übrigen Gläubiger, jeweils im Verhältnis der Höhe
  ihrer unbestrittenen oder durch unbedenkliche Urkunden bescheinigten Forderungen.“
* **§ 157 Abs 2 AußStrG:** „Zur Abgabe der Erbantrittserklärung ist den als Erben in Frage kommenden
  Personen eine angemessene Frist von mindestens vier Wochen zu setzen. Aus erheblichen Gründen kann
  ihnen auch eine Bedenkzeit eingeräumt werden, die insgesamt ein Jahr nicht überschreiten darf.“
* **§ 157 Abs 3 AußStrG:** „Versäumt eine solche Person die Frist, so ist sie dem weiteren Verfahren
  nicht mehr beizuziehen, solange sie die Erklärung nicht nachholt. Versäumt der gesetzliche Vertreter
  einer schutzberechtigten Person die Frist, so ist das Pflegschaftsgericht zu verständigen.“
* **§ 157 Abs 4 AußStrG:** „Wird keine Erbantrittserklärung abgegeben, so ist - sofern dies nicht
  schon geschehen ist - zur Vorbereitung des Verfahrens nach § 184 ein Verlassenschaftskurator zu
  bestellen.“
* **§ 158 AußStrG:** „(1) Sind keine Erben bekannt oder bestehen nach der Aktenlage Anhaltspunkte
  dafür, dass neben den bekannten Personen noch andere als Erben oder Pflichtteilsberechtigte in
  Betracht kommen, so hat sie der Gerichtskommissär durch öffentliche Bekanntmachung aufzufordern,
  ihre Ansprüche binnen sechs Monaten geltend zu machen. (2) Wird diese Frist versäumt, so kann die
  Verlassenschaft ohne Rücksicht auf die Ansprüche der unbekannten Erben oder Pflichtteilsberechtigten
  den bekannten Erben eingeantwortet oder für erblos erklärt werden. […]“
* **§ 161 Abs 1 AußStrG:** „Das Gericht hat im Rahmen des Vorbringens der Parteien und ihrer
  Beweisanbote das Erbrecht der Berechtigten festzustellen und die übrigen Erbantrittserklärungen
  abzuweisen. […]“
* **§ 164 AußStrG:** „Gibt eine Partei erst nach Feststellung des Erbrechts, aber bevor das Gericht an
  den Beschluss über die Einantwortung gebunden ist, eine Erbantrittserklärung ab, so ist neuerlich im
  Sinne der §§ 160 bis 163 vorzugehen, wobei auch eine Abweisung der Erbantrittserklärung, die
  Grundlage der früheren Entscheidung über das Erbrecht war, zulässig ist. Später sind erbrechtliche
  Ansprüche nur noch mit Klage geltend zu machen.“
* **§ 165 Abs 1 AußStrG:** „Ein Inventar ist zu errichten, 1. wenn eine bedingte Erbantrittserklärung
  abgegeben wurde; 2. wenn Personen, die als Pflichtteilsberechtigte in Frage kommen, minderjährig
  sind oder aus anderen Gründen einen gesetzlichen Vertreter benötigen; 3. wenn die Absonderung der
  Verlassenschaft (§ 812 ABGB) bewilligt wurde; 4. soweit auf eine Nacherbschaft Bedacht zu nehmen ist
  oder letztwillig eine Privatstiftung errichtet wurde; 5. wenn die Verlassenschaft dem Staat als
  erblos zufallen könnte (§ 184); 6. soweit eine dazu berechtigte Person oder der
  Verlassenschaftskurator dies beantragt; 7. wenn das Erbstatut die Haftung des Erben auf den Wert
  der Verlassenschaft beschränkt oder der Erbe durch Erklärung die Haftung darauf beschränkt.“
* **§ 177 AußStrG:** „Stehen die Erben und ihre Quoten fest und ist die Erfüllung der übrigen
  Voraussetzungen nachgewiesen, so hat das Gericht den Erben die Verlassenschaft einzuantworten
  (§ 797 ABGB).“
* **§ 178 Abs 1 AußStrG** (Stichworte): Der Einantwortungsbeschluss enthält Z 1 die Bezeichnung der
  Verlassenschaft, Z 2 die Bezeichnung der Erben, Z 3 „den Erbrechtstitel, die Erbquoten und den
  Hinweis auf ein allfälliges Erbteilungsübereinkommen“, Z 4 „die Art der abgegebenen
  Erbantrittserklärung (§ 800 ABGB)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AußStrG §153" --gericht Justiz` am 4. Dezember 2026.
* **OGH RS0135437** (`ECLI:AT:OGH0002:2025:RS0135437`): „Nach Überlassung an Zahlungs statt ist die
  Abgabe einer Erbantrittserklärung nur bei Fortsetzung des Verfahrens aufgrund des Bekanntwerdens
  weiterer Vermögenswerte (§ 183 AußStrG) zulässig.“ Im Modell: `erbantrittNachUeberlassung`.
* Zur Klammerung in § 153 Abs 1 (ob „keine Eintragungen“ nur die dritte Alternative betrifft) fand die
  Abfrage keinen Rechtssatz; das Modell liest den Wortlaut so, dass „und sind keine Eintragungen in die
  öffentlichen Bücher erforderlich“ nur zur Rechtsnachfolge von Gesetzes wegen gehört (**Lesart des
  Wortlauts**, nicht von der Rechtsprechung bestätigt).
* **Fassungen und Materialien** (Issue 32; Abfrage der Fassungen im RIS, Materialien auf parlament.gv.at).
  Bis 31. Dezember 2016 lautete Abs 1 (BGBl. I Nr. 111/2003, ab 1. Jänner 2005 unverändert): „Sind
  Aktiven der Verlassenschaft nicht vorhanden oder übersteigen sie nicht den Wert von 4 000 Euro und sind
  keine Eintragungen in die öffentlichen Bücher erforderlich, so unterbleibt die Abhandlung […]“. Dort
  gehörte die Eintragungsvoraussetzung also zur Wertgrenze. ErläutRV 224 BlgNR XXII. GP zu § 153 sagen
  dazu: „Aus dem geltenden Recht übernommen ist die weitere Einschränkung, dass keine bücherlichen
  Eintragungen auf Grund des Todesfalls zum Rechtserwerb erforderlich sein dürfen, insbesondere also keine
  Liegenschaften Verlassenschaftsbestandteil sind.“ Der Wortlaut „oder tritt die Rechtsnachfolge nach dem
  maßgebenden Recht von Gesetzes wegen ein und sind keine Eintragungen […] erforderlich“ stammt aus dem
  Erbrechts-Änderungsgesetz 2015 (ErläutRV 688 BlgNR XXV. GP, 5 000 Euro und die Alternative „von Gesetzes
  wegen“ ab 1. Jänner 2017); die Erläuterungen dazu nennen als Zweck: „Wenn ein solches Recht anzuwenden
  ist, soll ein (weiteres) Tätigwerden des Verlassenschaftsgerichts von einem Fortsetzungsantrag abhängen.
  Außerdem soll in Abs. 1 der Betrag valorisiert werden“. Dass die Eintragungsvoraussetzung künftig nur
  noch für die dritte Alternative gelten soll, steht dort nicht. Der Gesetzgeber hat also weder die Lesart
  des Modells noch ihr Gegenteil ausdrücklich entschieden; die frühere Fassung und die Erläuterungen von
  2003 sprechen eher dafür, dass die Eintragungsvoraussetzung auch für Aktiven bis 5 000 Euro gilt
  (**Vermutung**, nicht belegt). Das Modell behält die Lesart des Wortlauts und ist insoweit großzügiger.
* **Issue 32, teilweise (Stand 9. 12. 2026): Entscheidungstexte nach 2017.** Volltextsuche der RIS-OGD-API
  (Justiz, Entscheidungstexte, ab 1. 1. 2017; Suchworte „Abhandlung unterbleibt Liegenschaft“, „§ 153
  AußStrG Abhandlung unterbleibt“, „Unterbleiben der Abhandlung“ (zu viele Treffer, nicht alle durchgesehen), „Eintragungen in die
  öffentlichen Bücher“).
  Keine Entscheidung nach 2017 hat eine Liegenschaft in einem Nachlass bis 5 000 Euro zum Gegenstand und
  entscheidet die Klammerung; zwei Entscheidungen geben Abs 1 mit der Wertgrenze **nur beiläufig** wieder,
  verschieden:
  * **OGH 2 Ob 83/19y**, 29. 6. 2020 (`ECLI:AT:OGH0002:2021:E128506`, `JJT_20200629_OGH0002_0020OB00083_19Y0000_000`,
    Ermächtigung nach Abs 2; Aktiven ein Bankguthaben von 2 011,65 Euro, keine Liegenschaft): „Gemäß § 153
    Abs 1 AußStrG unterbleibt die Abhandlung unter anderem dann, wenn die Aktiven der Verlassenschaft
    5.000 EUR nicht übersteigen, keine Eintragungen in die öffentlichen Bücher erforderlich sind und kein
    Antrag auf Fortsetzung des Verlassenschaftsverfahrens gestellt wird.“ Das liest die Eintragungsvoraussetzung
    als Bedingung auch der Wertgrenze (`abhandlungUnterbleibtStreng`), die Frage war aber nicht
    entscheidungserheblich.
  * **OGH 2 Ob 21/26s**, 26. 3. 2026 (`ECLI:AT:OGH0002:2026:0020OB00021.26S.0326.000`,
    `JJT_20260326_OGH0002_0020OB00021_26S0000_000`, Fortsetzungsantrag eines Pflichtteilsverzichters): „Nach
    § 153 Abs 1 AußStrG unterbleibt (unter anderem) für den Fall, dass die Aktiven der Verlassenschaft den
    Wert von 5.000 EUR nicht übersteigen, die Abhandlung, wenn kein Antrag auf Fortsetzung des
    Verlassenschaftsverfahrens gestellt wird.“ Das nennt für die Wertgrenze keine Eintragungsvoraussetzung
    (so das Modell), auch hier ohne Entscheidung der Klammerung.
  Beides sind Wiedergaben des Gesetzes, kein Rechtssatz und keine Auslegung; die Frage bleibt **offen**, das
  Modell bleibt bei der Lesart des Wortlauts. `abhandlungUnterbleibtStreng` zeigt die Gegenlesart und den
  Unterschied (`klammerung_unterschied`).

## Befunde

* **Fünftausend Euro und kein Cent mehr (`grenze_5000_euro`):** Übersteigen die Aktiven 5 000 Euro
  (500 000 Cent) nicht, unterbleibt die Abhandlung ohne Fortsetzungsantrag; mit 5 000,01 Euro nicht
  (außer von Gesetzes wegen ohne Eintragung). Ein Fortsetzungsantrag hebt das Unterbleiben immer auf
  (`fortsetzungsantrag_verhindert_unterbleiben`), kleinere Aktiven unterbleiben nie seltener
  (`kleinere_aktiven_unterbleiben_nie_seltener`).
* **Überlassung nie nach unbedingter Erklärung (`unbedingte_erbantrittserklaerung_nie_ueberlassung`):**
  Gibt ein Erbe eine unbedingte Erbantrittserklärung ab, ist die Überlassung an Zahlungs statt
  ausgeschlossen, ebenso bei Insolvenzverfahren oder Antrag auf Überlassung als erblos (§ 154 Abs 1).
* **Verteilung geht nicht über die Masse (`verteilung_summe_hoechstens_masse`):** Kosten, Vertreter und
  anteilige Auszahlung an die übrigen Gläubiger ergeben zusammen höchstens die Aktiven.
* **Vier Wochen mindestens, ein Jahr höchstens (`frist_und_bedenkzeit`):** Eine Frist unter 28 Tagen
  ist unzulässig; Bedenkzeit gibt es nur aus erheblichem Grund und höchstens 365 Tage.
* **Späte Erklärung (`spaete_erklaerung_folgen`):** Vor Feststellung des Erbrechts wird sie normal
  behandelt, danach (aber vor Bindung an die Einantwortung) wird neuerlich vorgegangen, später
  nur mehr die Klage.
* **Bedingt heißt Inventar (`bedingt_braucht_inventar`):** § 165 Abs 1 Z 1; minderjährige
  Pflichtteilsberechtigte lösen es auch bei unbedingter Erklärung aus (`minderjaehriger_pflichtteil`).

**Annahmen:** Beträge in Cent (5 000 Euro = 500 000 Cent). Wochen und Jahr sind 7 und 365 Tage. „Sechs
Monate“ (§ 158) sind ganze Monate; die Frist ist erst bei mehr als sechs Monaten versäumt. Die
Reihenfolge der Ausgänge in `ausgang` (Unterbleiben vor Überlassung vor Einantwortung) ist eine
Modellentscheidung, das Gesetz ordnet die Fälle nicht. Die Klammerung in § 153 Abs 1 („oder … und“) ist
offen (siehe „Rechtsprechung“, Issue 32).

## Nicht modelliert

* Zuständigkeit (Gerichtskommissär, EuErbVO, Art. 10, 11), Sicherungsmaßnahmen, Sperre, Siegelung,
  Verlassenschaftskurator, Verlassenschaftsinsolvenz, Vertretung durch Rechtsanwalt oder Notar.
* §§ 146 bis 152, 155, 156, 159, 160, 162, 163, 166 bis 176, 179 bis 189 AußStrG (unter anderem
  Gläubigerkonvokation, Erbteilungsübereinkommen, Absonderung, Amtsbestätigung, Rechtsmittel).
* Die Kosten des Verfahrens und die Gebühren des Gerichtskommissärs; Bewertung der Aktiven.
* § 178 Abs 2 bis 7 (weiterer Inhalt und Zustellung des Einantwortungsbeschlusses).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AussStrG.Verlassenschaftsverfahren

open ABGB

/-! ## Einleitung und Todesfallaufnahme (§§ 143, 145) -/

/-- Einleitung des Verlassenschaftsverfahrens. -/
inductive Einleitung where
  /-- Von Amts wegen (§ 143 Abs 1). -/
  | vonAmtsWegen
  /-- Auf Antrag einer Partei, die ihre Erbenstellung bescheinigt (§ 143 Abs 2). -/
  | aufAntrag
  /-- Noch nicht: Todesfall nicht bekannt oder in Abs 2 Fall ohne Antrag. -/
  | nochNicht
  deriving DecidableEq, Repr

/-- § 143 AußStrG. `todBekannt`: durch öffentliche Urkunde oder sonst auf unzweifelhafte Weise;
    `nurAuslandOderEuErbVO`: Abs 2 (Verlassenschaft ausschließlich im Ausland oder
    Abhandlungszuständigkeit nach Art. 10 Abs. 2 oder 11 EuErbVO). -/
def einleitung (todBekannt nurAuslandOderEuErbVO antragMitErbenstellung : Bool) : Einleitung :=
  if !todBekannt then .nochNicht
  else if nurAuslandOderEuErbVO then (if antragMitErbenstellung then .aufAntrag else .nochNicht)
  else .vonAmtsWegen

/-- Angaben der Todesfallaufnahme nach § 145 Abs 2 AußStrG. -/
inductive Angabe where
  /-- Z 1: Person, letzter Wohnsitz, Zuständigkeit. -/
  | personUndZustaendigkeit
  /-- Z 2: hinterlassenes Vermögen samt Rechten und Verbindlichkeiten. -/
  | vermoegenUndVerbindlichkeiten
  /-- Z 3: Begräbniskosten und wer sie vorgestreckt hat. -/
  | begraebniskosten
  /-- Z 4: Urkunden über letztwillige Anordnungen, Widerruf, Verträge, Zeugen. -/
  | urkundenUndZeugen
  /-- Z 5: gesetzliche und letztwillig berufene Erben. -/
  | erben
  /-- Z 6: Personen, deren gesetzlicher Vertreter der Verstorbene war. -/
  | vertretene
  deriving DecidableEq, Repr

/-- Alle sechs Angaben. -/
def alleAngaben : List Angabe :=
  [.personUndZustaendigkeit, .vermoegenUndVerbindlichkeiten, .begraebniskosten, .urkundenUndZeugen,
   .erben, .vertretene]

/-- § 145 Abs 2: Die Todesfallaufnahme ist vollständig, wenn alle sechs Angaben vorliegen. -/
def vollstaendig (angaben : List Angabe) : Bool :=
  alleAngaben.all fun a => angaben.contains a

/-! ## Unterbleiben, Ermächtigung, Überlassung (§§ 153, 154) -/

/-- Wertgrenze des § 153 Abs 1 in Cent: 5 000 Euro. -/
def wertgrenze : Nat := 500000

/-- § 153 Abs 1 AußStrG: Die Abhandlung unterbleibt, wenn kein Antrag auf Fortsetzung gestellt wird
    und die Aktiven die Grenze nicht übersteigen (einschließlich „nicht vorhanden“) oder die
    Rechtsnachfolge von Gesetzes wegen eintritt und keine Eintragung in die öffentlichen Bücher
    nötig ist (Lesart: „und“ nur zur dritten Alternative; bis 2016 galt die Eintragungsvoraussetzung für
    die Wertgrenze, siehe „Rechtsprechung“: **offen**). -/
def abhandlungUnterbleibt (aktivenCent : Nat) (vonGesetzesWegen eintragungNoetig fortsetzungsantrag : Bool) :
    Bool :=
  !fortsetzungsantrag && (decide (aktivenCent ≤ wertgrenze) || (vonGesetzesWegen && !eintragungNoetig))

/-- Gegenlesart zu `abhandlungUnterbleibt` (Issue 32): Die Eintragungsvoraussetzung gilt für beide
    Alternativen. Für die Wertgrenze war das bis 2016 der Wortlaut (Fassung BGBl. I Nr. 111/2003, damals
    ohne die Alternative „von Gesetzes wegen“); so gibt auch OGH 2 Ob 83/19y Abs 1 beiläufig wieder. Nur zum Vergleich; das Modell folgt `abhandlungUnterbleibt`. -/
def abhandlungUnterbleibtStreng (aktivenCent : Nat) (vonGesetzesWegen eintragungNoetig fortsetzungsantrag : Bool) :
    Bool :=
  !fortsetzungsantrag && !eintragungNoetig && (decide (aktivenCent ≤ wertgrenze) || vonGesetzesWegen)

/-- § 153 Abs 2 AußStrG: Ermächtigung zur Übernahme auf Antrag, bei österreichischem Recht und
    bescheinigtem Anspruch. -/
def ermaechtigung (oesterreichischesRecht antrag anspruchBescheinigt : Bool) : Bool :=
  oesterreichischesRecht && antrag && anspruchBescheinigt

/-- § 154 Abs 1 AußStrG: Überlassung an Zahlungs statt: österreichisches Recht, überschuldet
    (Passiven über Aktiven), Antrag, und weder unbedingte Erbantrittserklärung noch Antrag auf
    Überlassung als erblos noch Verlassenschaftsinsolvenzverfahren. -/
def ueberlassungAnZahlungsStatt (oesterreichischesRecht : Bool) (aktiven passiven : Nat)
    (antrag unbedingteErbantritt antragErblos insolvenz : Bool) : Bool :=
  oesterreichischesRecht && decide (aktiven < passiven) && antrag && !unbedingteErbantritt &&
    !antragErblos && !insolvenz

/-- § 154 Abs 2 AußStrG: Verteilung der Aktiven der Reihe nach: Kosten (§§ 46, 47 IO), gesetzlicher
    Vertreter des Verstorbenen, dann anteilig im Verhältnis der Forderungen an alle übrigen
    Gläubiger. Ergebnis: (Kosten, Vertreter, Auszahlungen an die Gläubiger in Cent). Kein Gläubiger
    erhält mehr als seine Forderung. -/
def verteile (masse kosten vertreter : Nat) (glaeubiger : List Nat) : Nat × Nat × List Nat :=
  let k := min masse kosten
  let v := min (masse - k) vertreter
  let rest := min (masse - k - v) glaeubiger.sum
  (k, v, TestamentVermaechtnis.anteile rest glaeubiger.sum glaeubiger)

/-- OGH RS0135437: Nach Überlassung an Zahlungs statt ist eine Erbantrittserklärung nur bei
    Fortsetzung des Verfahrens wegen weiterer Vermögenswerte (§ 183 AußStrG) zulässig. -/
def erbantrittNachUeberlassung (verfahrenFortgesetztWegenWeiteremVermoegen : Bool) : Bool :=
  verfahrenFortgesetztWegenWeiteremVermoegen

/-! ## Erbantrittserklärung im Verfahren (§§ 157, 158, 161, 164) -/

/-- § 157 Abs 2 Satz 1: Die Frist beträgt mindestens vier Wochen (28 Tage). -/
def fristZulaessig (tage : Nat) : Bool := decide (28 ≤ tage)

/-- § 157 Abs 2 Satz 2: Bedenkzeit nur aus erheblichen Gründen, insgesamt höchstens ein Jahr
    (365 Tage). -/
def bedenkzeitZulaessig (erheblicherGrund : Bool) (bedenktage : Nat) : Bool :=
  decide (bedenktage = 0) || (erheblicherGrund && decide (bedenktage ≤ 365))

/-- Folge der Fristversäumnis (§ 157 Abs 3). -/
inductive FolgeSaeumnis where
  /-- Beigezogen (Frist gewahrt oder Erklärung nachgeholt). -/
  | beigezogen
  /-- Dem weiteren Verfahren nicht mehr beizuziehen, solange nicht nachgeholt. -/
  | nichtMehrBeigezogen
  /-- Gesetzlicher Vertreter einer schutzberechtigten Person: Pflegschaftsgericht verständigen. -/
  | pflegschaftsgerichtVerstaendigen
  deriving DecidableEq, Repr

/-- § 157 Abs 3 AußStrG. -/
def folgeSaeumnis (fristVersaeumt nachgeholt vertreterSchutzberechtigter : Bool) : FolgeSaeumnis :=
  if !fristVersaeumt || nachgeholt then .beigezogen
  else if vertreterSchutzberechtigter then .pflegschaftsgerichtVerstaendigen
  else .nichtMehrBeigezogen

/-- § 157 Abs 4: Ohne jede Erbantrittserklärung ist ein Verlassenschaftskurator zu bestellen. -/
def kuratorNoetig (anzahlErklaerungen : Nat) : Bool := decide (anzahlErklaerungen = 0)

/-- § 158 Abs 2: Die Frist zur Geltendmachung ist nach mehr als sechs ganzen Monaten versäumt; dann
    kann ohne Rücksicht auf unbekannte Erben und Pflichtteilsberechtigte eingeantwortet werden. -/
def ohneRuecksichtMoeglich (monateSeitBekanntmachung : Nat) : Bool :=
  decide (6 < monateSeitBekanntmachung)

/-- Stand des Verfahrens für eine späte Erbantrittserklärung (§§ 161, 164). -/
inductive Stand where
  /-- Das Erbrecht ist noch nicht festgestellt (§ 161). -/
  | vorFeststellung
  /-- Erbrecht festgestellt, das Gericht ist an den Einantwortungsbeschluss noch nicht gebunden. -/
  | nachFeststellungVorBindung
  /-- Das Gericht ist an den Einantwortungsbeschluss gebunden. -/
  | nachBindung
  deriving DecidableEq, Repr

/-- Umgang mit der Erbantrittserklärung. -/
inductive Behandlung where
  /-- Normal im Verfahren über das Erbrecht behandeln (§§ 160 bis 163). -/
  | normal
  /-- Neuerlich nach §§ 160 bis 163 vorgehen (§ 164 Satz 1). -/
  | neuerlichVorgehen
  /-- Nur mehr mit Klage geltend zu machen (§ 164 Satz 2). -/
  | nurKlage
  deriving DecidableEq, Repr

/-- §§ 161, 164 AußStrG. -/
def spaeteErklaerung : Stand → Behandlung
  | .vorFeststellung => .normal
  | .nachFeststellungVorBindung => .neuerlichVorgehen
  | .nachBindung => .nurKlage

/-! ## Inventar und Einantwortung (§§ 165, 177) -/

/-- Die sieben Anlässe für ein Inventar nach § 165 Abs 1 AußStrG. -/
structure InventarAnlass where
  /-- Z 1: bedingte Erbantrittserklärung. -/
  bedingteErklaerung : Bool := false
  /-- Z 2: minderjährige oder vertretungsbedürftige Pflichtteilsberechtigte. -/
  schutzbeduerftigerPflichtteil : Bool := false
  /-- Z 3: Absonderung bewilligt (§ 812 ABGB). -/
  absonderung : Bool := false
  /-- Z 4: Nacherbschaft oder Privatstiftung. -/
  nacherbschaftOderStiftung : Bool := false
  /-- Z 5: Verlassenschaft könnte dem Staat erblos zufallen. -/
  erblos : Bool := false
  /-- Z 6: Antrag einer berechtigten Person oder des Kurators. -/
  antrag : Bool := false
  /-- Z 7: Haftung auf den Wert der Verlassenschaft beschränkt. -/
  haftungBeschraenkt : Bool := false
  deriving DecidableEq, Repr

/-- § 165 Abs 1: Ein Inventar ist zu errichten, wenn mindestens einer der Anlässe vorliegt. -/
def inventarErforderlich (a : InventarAnlass) : Bool :=
  a.bedingteErklaerung || a.schutzbeduerftigerPflichtteil || a.absonderung ||
    a.nacherbschaftOderStiftung || a.erblos || a.antrag || a.haftungBeschraenkt

/-- Anlass Z 1 aus der Art der Erbantrittserklärung (§ 800 ABGB). -/
def istBedingt : Erbantritt.Art → Bool
  | .bedingt => true
  | .unbedingt => false

/-- § 177: Einantwortung, wenn die Erben und ihre Quoten feststehen und die übrigen
    Voraussetzungen nachgewiesen sind. -/
def einzuantworten (erbenFest quotenFest voraussetzungenNachgewiesen : Bool) : Bool :=
  erbenFest && quotenFest && voraussetzungenNachgewiesen

/-! ## Ausgang des Verfahrens (Modell) -/

/-- Ausgang des Verfahrens. -/
inductive Ausgang where
  | abhandlungUnterbleibt
  | ueberlassungAnZahlungsStatt
  | einantwortung
  | verfahrenLaeuft
  deriving DecidableEq, Repr

/-- Lage der Verlassenschaft. -/
structure Lage where
  aktiven : Nat
  passiven : Nat := 0
  oesterreichischesRecht : Bool := true
  vonGesetzesWegen : Bool := false
  eintragungNoetig : Bool := true
  fortsetzungsantrag : Bool := false
  glaeubigerantrag : Bool := false
  unbedingteErbantritt : Bool := false
  antragErblos : Bool := false
  insolvenz : Bool := false
  einantwortungsreif : Bool := false
  deriving DecidableEq, Repr

/-- Modell: Unterbleiben (§ 153 Abs 1), sonst Überlassung (§ 154), sonst Einantwortung (§ 177), sonst
    läuft das Verfahren weiter. Die Reihenfolge ist Modellentscheidung. -/
def ausgang (l : Lage) : Ausgang :=
  if abhandlungUnterbleibt l.aktiven l.vonGesetzesWegen l.eintragungNoetig l.fortsetzungsantrag then
    .abhandlungUnterbleibt
  else if ueberlassungAnZahlungsStatt l.oesterreichischesRecht l.aktiven l.passiven l.glaeubigerantrag
      l.unbedingteErbantritt l.antragErblos l.insolvenz then .ueberlassungAnZahlungsStatt
  else if l.einantwortungsreif then .einantwortung
  else .verfahrenLaeuft

/-! ## Sätze -/

/-- § 153 Abs 1: Ein Fortsetzungsantrag verhindert das Unterbleiben immer. -/
theorem fortsetzungsantrag_verhindert_unterbleiben (a : Nat) (g e : Bool) :
    abhandlungUnterbleibt a g e true = false := by
  simp [abhandlungUnterbleibt]

/-- Kleinere Aktiven unterbleiben nie seltener: Unterbleibt die Abhandlung bei Aktiven `a`, dann auch
    bei kleineren Aktiven `b ≤ a` (sonst gleiche Umstände). -/
theorem kleinere_aktiven_unterbleiben_nie_seltener (a b : Nat) (h : b ≤ a) (g e f : Bool)
    (hu : abhandlungUnterbleibt a g e f = true) : abhandlungUnterbleibt b g e f = true := by
  simp [abhandlungUnterbleibt] at hu ⊢
  rcases hu with ⟨hf, hu⟩
  refine ⟨hf, ?_⟩
  rcases hu with hu | hu
  · exact Or.inl (Nat.le_trans h hu)
  · exact Or.inr hu

/-- § 153 Abs 1: Die Grenze liegt bei 5 000 Euro einschließlich; mit 5 000,01 Euro unterbleibt die
    Abhandlung nur, wenn die Rechtsnachfolge von Gesetzes wegen eintritt und keine Eintragung nötig
    ist. -/
theorem grenze_5000_euro :
    abhandlungUnterbleibt 0 false true false = true ∧
    abhandlungUnterbleibt 500000 false true false = true ∧
    abhandlungUnterbleibt 500001 false true false = false ∧
    abhandlungUnterbleibt 500001 true false false = true ∧
    abhandlungUnterbleibt 500001 true true false = false ∧
    abhandlungUnterbleibt 100 false true true = false := by
  decide

/-- Issue 32: Die strenge Lesart unterbleibt nie häufiger als das Modell; sie unterscheidet sich genau
    bei nötiger Eintragung (etwa einer Liegenschaft) und Aktiven bis 5 000 Euro. Beide Seiten der Grenze
    sind erreicht: mit Liegenschaft unterbleibt die Abhandlung nach dem Modell, nicht nach der
    strengen Lesart; ohne Eintragung stimmen beide überein. -/
theorem klammerung_unterschied :
    (∀ a g e f, abhandlungUnterbleibtStreng a g e f = true → abhandlungUnterbleibt a g e f = true) ∧
    abhandlungUnterbleibt 300000 false true false = true ∧
    abhandlungUnterbleibtStreng 300000 false true false = false ∧
    abhandlungUnterbleibt 300000 false false false = true ∧
    abhandlungUnterbleibtStreng 300000 false false false = true := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro a g e f h
  cases f <;> cases g <;> cases e <;> simp_all [abhandlungUnterbleibt, abhandlungUnterbleibtStreng]

/-- § 154 Abs 1: Eine unbedingte Erbantrittserklärung schließt die Überlassung aus. Ebenso ein
    Insolvenzverfahren und ein Antrag auf Überlassung als erblos. -/
theorem unbedingte_erbantrittserklaerung_nie_ueberlassung (r : Bool) (a p : Nat) (g er i : Bool) :
    ueberlassungAnZahlungsStatt r a p g true er i = false ∧
    ueberlassungAnZahlungsStatt r a p g false true i = false ∧
    ueberlassungAnZahlungsStatt r a p g false er true = false := by
  simp [ueberlassungAnZahlungsStatt]

/-- Ohne Überschuldung gibt es keine Überlassung an Zahlungs statt. -/
theorem ueberlassung_braucht_ueberschuldung (r : Bool) (a p : Nat) (h : p ≤ a) (g u er i : Bool) :
    ueberlassungAnZahlungsStatt r a p g u er i = false := by
  have : ¬ a < p := Nat.not_lt.2 h
  simp [ueberlassungAnZahlungsStatt, this]

/-- Der Ausgang „Überlassung“ erfordert immer: keine unbedingte Erbantrittserklärung. -/
theorem ausgang_ueberlassung_nie_mit_unbedingter_erklaerung (l : Lage)
    (h : l.unbedingteErbantritt = true) : ausgang l ≠ .ueberlassungAnZahlungsStatt := by
  simp only [ausgang, ueberlassungAnZahlungsStatt, h, Bool.not_true, Bool.and_false, Bool.false_and,
    Bool.false_eq_true, ite_false]
  split <;> (try split) <;> simp

/-- § 154 Abs 2: Kosten, Vertreter und Auszahlungen an die übrigen Gläubiger ergeben zusammen
    höchstens die Masse (sofern Forderungen bestehen). -/
theorem verteilung_summe_hoechstens_masse (masse kosten vertreter : Nat) (gl : List Nat)
    (hn : 0 < gl.sum) :
    (verteile masse kosten vertreter gl).1 + (verteile masse kosten vertreter gl).2.1 +
      (verteile masse kosten vertreter gl).2.2.sum ≤ masse := by
  simp only [verteile]
  have h := TestamentVermaechtnis.beitraege_summe_hoechstens_leistung
    (min (masse - min masse kosten - min (masse - min masse kosten) vertreter) gl.sum) gl.sum gl hn
    (Nat.le_refl _)
  omega

/-- Beispiel: Masse 10 000 Euro, Kosten 1 500 Euro, Vertreter 500 Euro, Forderungen 6 000 und
    4 000 Euro: Rest 8 000 Euro, anteilig 4 800 und 3 200 Euro. -/
theorem verteilung_beispiel :
    verteile 1000000 150000 50000 [600000, 400000] = (150000, 50000, [480000, 320000]) := by
  decide

/-- § 145 Abs 2: Die Todesfallaufnahme hat sechs Angaben; fehlt eine, ist sie unvollständig. -/
theorem todesfallaufnahme_sechs_angaben :
    alleAngaben.length = 6 ∧ vollstaendig alleAngaben = true ∧
    vollstaendig (alleAngaben.erase .begraebniskosten) = false := by
  decide

/-- § 143: Alle drei Ausgänge der Einleitung. -/
theorem einleitung_ausgaenge :
    einleitung true false false = .vonAmtsWegen ∧ einleitung true true true = .aufAntrag ∧
    einleitung true true false = .nochNicht ∧ einleitung false false false = .nochNicht := by
  decide

/-- § 153 Abs 2: Die Ermächtigung braucht alle drei Voraussetzungen. -/
theorem ermaechtigung_braucht_alle :
    ermaechtigung true true true = true ∧ ermaechtigung false true true = false ∧
    ermaechtigung true false true = false ∧ ermaechtigung true true false = false := by
  decide

/-- § 157: Frist (vier Wochen) und Bedenkzeit (ein Jahr, nur aus erheblichem Grund). -/
theorem frist_und_bedenkzeit :
    fristZulaessig 27 = false ∧ fristZulaessig 28 = true ∧
    bedenkzeitZulaessig false 0 = true ∧ bedenkzeitZulaessig false 30 = false ∧
    bedenkzeitZulaessig true 365 = true ∧ bedenkzeitZulaessig true 366 = false := by
  decide

/-- § 157 Abs 3 und 4: alle Folgen der Versäumnis, und der Kurator bei fehlender Erklärung. -/
theorem versaeumnis_folgen :
    folgeSaeumnis false false false = .beigezogen ∧ folgeSaeumnis true true false = .beigezogen ∧
    folgeSaeumnis true false false = .nichtMehrBeigezogen ∧
    folgeSaeumnis true false true = .pflegschaftsgerichtVerstaendigen ∧
    kuratorNoetig 0 = true ∧ kuratorNoetig 1 = false := by
  decide

/-- § 158: Nach sechs Monaten noch nicht, nach mehr als sechs ohne Rücksicht auf unbekannte Erben. -/
theorem unbekannte_erben_frist :
    ohneRuecksichtMoeglich 6 = false ∧ ohneRuecksichtMoeglich 7 = true := by
  decide

/-- §§ 161, 164: Eine späte Erbantrittserklärung wird je nach Stand verschieden behandelt. -/
theorem spaete_erklaerung_folgen :
    spaeteErklaerung .vorFeststellung = .normal ∧
    spaeteErklaerung .nachFeststellungVorBindung = .neuerlichVorgehen ∧
    spaeteErklaerung .nachBindung = .nurKlage := by
  decide

/-- § 165 Abs 1 Z 1 und § 800 ABGB: Eine bedingte Erbantrittserklärung führt immer zum Inventar. -/
theorem bedingt_braucht_inventar (a : InventarAnlass) (art : Erbantritt.Art)
    (h : istBedingt art = true) :
    inventarErforderlich { a with bedingteErklaerung := istBedingt art } = true := by
  simp [inventarErforderlich, h]

/-- § 165 Abs 1 Z 2: Ein minderjähriger Pflichtteilsberechtigter löst das Inventar auch bei
    unbedingter Erbantrittserklärung aus; ohne jeden Anlass gibt es keines. -/
theorem minderjaehriger_pflichtteil :
    inventarErforderlich { bedingteErklaerung := istBedingt Erbantritt.Art.unbedingt,
                           schutzbeduerftigerPflichtteil := true } = true ∧
    inventarErforderlich {} = false := by
  decide

/-- § 177: Einantwortung braucht alle drei Voraussetzungen. -/
theorem einantwortung_braucht_alle :
    einzuantworten true true true = true ∧ einzuantworten false true true = false ∧
    einzuantworten true false true = false ∧ einzuantworten true true false = false := by
  decide

/-- RS0135437: Nach Überlassung an Zahlungs statt nur bei Fortsetzung wegen weiterer Vermögenswerte. -/
theorem erbantritt_nach_ueberlassung :
    erbantrittNachUeberlassung true = true ∧ erbantrittNachUeberlassung false = false := by
  decide

/-- Alle vier Ausgänge des Verfahrens kommen vor: kleiner Nachlass (Unterbleiben), überschuldet auf
    Gläubigerantrag (Überlassung), werthaltig und reif (Einantwortung), werthaltig und nicht reif
    (läuft). -/
theorem ausgang_alle_ausgaenge :
    ausgang { aktiven := 480000 } = .abhandlungUnterbleibt ∧
    ausgang { aktiven := 2000000, passiven := 5000000, glaeubigerantrag := true }
      = .ueberlassungAnZahlungsStatt ∧
    ausgang { aktiven := 2000000, einantwortungsreif := true } = .einantwortung ∧
    ausgang { aktiven := 2000000 } = .verfahrenLaeuft := by
  decide

/-- Ein Fortsetzungsantrag macht aus dem Unterbleiben (kleiner Nachlass) ein laufendes oder
    einantwortungsreifes Verfahren, nie ein Unterbleiben. -/
theorem fortsetzung_macht_aus_unterbleiben_verfahren (l : Lage) (h : l.fortsetzungsantrag = true) :
    ausgang l ≠ .abhandlungUnterbleibt := by
  have h1 : abhandlungUnterbleibt l.aktiven l.vonGesetzesWegen l.eintragungNoetig
      l.fortsetzungsantrag = false := by
    rw [h]; exact fortsetzungsantrag_verhindert_unterbleiben _ _ _
  simp only [ausgang, h1, Bool.false_eq_true, ite_false]
  split <;> (try split) <;> simp

end AustrianLawLean.AussStrG.Verlassenschaftsverfahren
