import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Aufgaben und Beschlüsse des Gläubigerausschusses, Aufhebung durch das Gericht (§§ 89, 95 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 89 (`NOR40236940`), § 95 (`NOR40236943`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 117 (`NOR40181497`). Bestellung und Zusammensetzung (§ 88) und das Gericht an seiner Stelle (§ 90) stehen in `IO.Glaeubigerausschuss`.

* **§ 89 Abs 1:** Der Ausschuss hat den Verwalter „zu überwachen und zu unterstützen“ und seine Kasse durch „wenigstens zwei seiner Mitglieder“ prüfen zu lassen, „von Zeit zu Zeit“ und wenn es das Gericht anordnet.
* **§ 89 Abs 2:** Mitglieder dürfen Sachen der Masse, auch durch Dritte, „anders als durch Übernahmsantrag oder bei einer öffentlichen Versteigerung nur mit Genehmigung der Gläubigerversammlung an sich bringen“. Sie haften „allen Beteiligten“ für pflichtwidriges Verhalten.
* **§ 89 Abs 3:** Gericht oder Verwalter berufen schriftlich ein. In den Fällen des § 117 ist „auch der Schuldner“ zu verständigen, er darf teilnehmen. Jedes Mitglied kann die Einberufung beantragen; sie ist nötig, „wenn es von der Mehrheit des Gläubigerausschusses beantragt wird“. Ein Beschluss braucht „so vieler Stimmen, als der Mehrheit aller Mitglieder des Gläubigerausschusses entspricht“. „In eigener Sache kann niemand mitstimmen.“
* **§ 89 Abs 5:** „keine Belohnung, wohl aber der Ersatz ihrer notwendigen Auslagen“; für besonders übertragene Geschäfte ist mit Genehmigung des Gerichts eine Vergütung möglich.
* **§ 95 Abs 2:** Das Gericht hat einen Beschluss des Ausschusses oder der Gläubigerversammlung „von Amts wegen oder auf Antrag des Insolvenzverwalters oder jedes Mitglieds des Gläubigerausschusses binnen acht Tagen aufzuheben, wenn er dem gemeinsamen Interesse der Insolvenzgläubiger widerspricht oder andere gleich gewichtige Gründe vorliegen“.
* **§ 95 Abs 3:** „In dringenden Fällen“ kann es ihn „zur Unterbindung eines offenbaren Nachteils“ durch eine andere Verfügung ersetzen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 89 0/3, § 95 0/18; VwGH und VfGH zur IO: je 0. Alle Rechtssätze der Justiz sind gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 17/97a, 8 Ob 2116/96a, 8 Ob 34/95, 8 Ob 198/99x, 8 Ob 25/15g, 8 Ob 30/15t (beide Entscheidungen).

* **OGH 8 Ob 17/97a, RS0107282** (zur KO, 1997): Es zählt die »Mehrheit aller Mitglieder, nicht bloß der Mehrheit der Anwesenden oder Abstimmenden«. Dass der Ausschuss das Anbot einer Bank abgelehnt hat, macht die Abstimmung über die Ausscheidung danach nicht zu ihrer eigenen Sache.
* **OGH 8 Ob 2116/96a, RS0103952** (zur KO, 1996), zur Abstimmung in der Gläubigerversammlung (§ 92 Abs 4 KO, heute § 92 Abs 3): Eigene Sache ist es, wenn jemand »von einer Verpflichtung befreit oder Vorteilsempfänger oder Subjekt des abzuschließenden Rechtsgeschäftes werden soll«; zum Beispiel, wenn seine Beteiligung an der Gesellschaft, die von der Masse kauft, höher ist »als sein Anteil an den gesamten Konkursforderungen«. **RS0103953:** Dann hat er auch keinen Rekurs.
* **OGH RS0065396** (zur KO, zuletzt 1997): Das Gericht prüft auch die »Zweckmäßigkeit« des Beschlusses.
* **OGH 8 Ob 25/15g, RS0065314** (2015): Hebt das Gericht den Beschluss nicht innerhalb der Frist auf, bleibt er wirksam; einen Beschluss, dass es nicht eingreift, sieht das Gesetz nicht vor. **8 Ob 30/15t** (30. Juli 2015): Auch eine Genehmigung durch das Gericht ist nach § 95 nicht vorgesehen.
* **OGH 8 Ob 198/99x, RS0112603** (zur KO, 1999): Muss der Ausschuss genehmigen, hat das Gericht »kein eigenes Weisungsrecht«, nur die Rechte aus § 95.
* **OGH 8 Ob 34/95, RS0081665** (zur KO, zuletzt 2012): Der Schuldner kann in den Angelegenheiten der §§ 116 und 117 gegen den Beschluss des Gerichts nach § 95 Rekurs erheben. **RS0102114** (zur KO, zuletzt 2022): Im Verwertungsverfahren haben nur »der Masseverwalter, der Gemeinschuldner und die einzelnen Mitglieder des Gläubigerausschusses« ein Rekursrecht, nicht der einzelne Gläubiger. 8 Ob 2116/96a nennt das überstimmte Mitglied, nicht aber das befangene. **RS0065337** (zur KO, 1962): Geht es um den Beschluss, eine Masseforderung anzuerkennen, »steht den Gläubigern dritter Klasse der Revisionsrekurs zu«.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP: ‚Aus Gründen der Transparenz‘ darf der Schuldner beim Verkauf des Unternehmens und bei den anderen Geschäften des § 117 teilnehmen. Rechtssicherheit soll dadurch entstehen, dass eine Reaktion des Gerichts ‚innerhalb einer bestimmten Frist erforderlich ist‘.

## Befunde

* **Wer nicht zur Sitzung kommt, stimmt praktisch dagegen** (`io_ausschuss_beschluss`): Von fünf Mitgliedern müssen drei zustimmen, auch wenn nur drei da sind.
* **Der Schuldner darf dabei sein, wenn über den Verkauf seines Unternehmens beraten wird** (`io_ausschuss_einberufung`).
* **Ein Beschluss des Ausschusses hält, wenn das Gericht nicht binnen acht Tagen eingreift** (`io_beschluss_aufhebung`).
* **Mitglieder arbeiten ohne Bezahlung** (`io_ausschuss_belohnung`).

## Auslegung

* **Mehrheit, wenn jemand befangen ist** (§ 89 Abs 3): Das Mitglied stimmt nicht mit, zählt aber bei „aller Mitglieder“ weiter; so der Wortlaut. Gegenlesart: Die Mehrheit richtet sich nach den übrigen Mitgliedern. Rechtsprechung dazu ist nicht gefunden.
* **Eigene Sache im Ausschuss:** § 89 Abs 3 und § 92 Abs 3 verwenden denselben Ausdruck. Das Modell überträgt deshalb RS0103952 von der Versammlung auf den Ausschuss. Hängt der Beschluss davon ab, ob jemand befangen ist, und ist das nicht geklärt, bleibt er `offen`.
* **Kleinere Beteiligung am Käufer:** RS0103952 nennt nur ein Beispiel. Ist die Beteiligung nicht höher als der Anteil an den Forderungen, bleibt die Befangenheit `offen`.
* **Beginn der acht Tage** (§ 95 Abs 2): Das Gesetz sagt nicht, ob sie ab dem Beschluss oder ab der Mitteilung an das Gericht laufen, und nicht, ob sich das Ende an einem Wochenende verschiebt. Dazwischen ist das Ergebnis `offen`.
* **Schuldner und einzelne Gläubiger** können die Aufhebung nur anregen; das Gericht kann von Amts wegen handeln.
* **Rekurs in anderen Sachen** als den §§ 116 und 117: RS0081665, RS0102114 und RS0103953 sagen nur etwas über die Verwertung; sonst `offen`, auch beim einzelnen Gläubiger: RS0065337 gab ihm 1962 ein Rechtsmittel, allerdings bevor das Antragsrecht auf Verwalter und Mitglieder beschränkt wurde (RS0065379).
* **Erwerb nach Genehmigung:** Die Genehmigung nach Abs 2 ersetzt nicht jene nach § 117.

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Verständigung des Schuldners und die acht Tage gehen auf BGBl. I Nr. 75/2002 zurück, in Kraft seit 1. Juli 2002.
* § 95 in der Fassung davor (`NOR12039501`) kannte keine acht Tage; das Gericht hatte „unverzüglich zu entscheiden“. Für Beschlüsse vor dem 1. Juli 2002 antwortet `aufheben` mit `none`. Eine Übergangsregel für ältere Verfahren vermerkt das RIS bei § 95 nicht; gerechnet ist nach dem Tag des Beschlusses.
* Die anderen Funktionen kennen keinen Stichtag.

## Nicht modelliert

* Höhe der Ordnungsstrafen, Minderheitsbericht, wann ein Geschäft eine Genehmigung des Ausschusses braucht (§§ 116, 117).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89, 95 IO (Gläubigerausschuss: Beschluss, Einberufung, Erwerb aus der Masse, Haftung, Belohnung; Aufhebung durch das Gericht), OGH 8 Ob 17/97a, 8 Ob 2116/96a, 8 Ob 25/15g | `io_ausschuss_beschluss`, `io_ausschuss_befangen`, `io_ausschuss_einberufung`, `io_ausschuss_erwerb`, `io_ausschuss_haftung`, `io_ausschuss_belohnung`, `io_beschluss_aufhebung`, `io_beschluss_ersatz`, `io_beschluss_antrag_rekurs`

namespace AustrianLawLean.IO.AusschussBeschluesse

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (Vorhaben)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Beschluss und Befangenheit (§ 89 Abs 3) -/

/-- Ein Mitglied bei der Abstimmung. Keine Voreinstellung. -/
structure Mitglied where
  /-- Es stimmt für den Antrag; `false` auch, wenn es dagegen stimmt, sich enthält oder fehlt. -/
  dafuer : Bool
  /-- Es geht um seine eigene Sache; siehe `eigeneSache`. -/
  eigeneSache : Wertung
  deriving DecidableEq, Repr

/-- § 89 Abs 3 Satz 3 und 5: Hat der Ausschuss den Antrag angenommen? `ausschuss`: alle Mitglieder, auch die abwesenden und die befangenen. Offen, wenn es auf die Stimme eines Mitglieds ankommt, dessen Befangenheit nicht geklärt ist.
    * @key p89/abs3/satz3
    * @key p89/abs3/satz5
    * @nicht-modelliert p89/abs3/satz4: Abstimmung auf schriftlichem Weg; die Mehrheit ist dieselbe. -/
def beschlossen (ausschuss : List Mitglied) : Wertung :=
  if ausschuss.length < 2 * (ausschuss.filter fun m => m.dafuer && m.eigeneSache = .nein).length then .ja
  else if ausschuss.length < 2 * (ausschuss.filter fun m => m.dafuer && m.eigeneSache ≠ .ja).length then .offen else .nein

/-- Fünf Mitglieder: Drei Stimmen genügen, zwei nicht, auch wenn zwei fehlen. Vier Mitglieder: Zwei genügen nicht. Die Stimme in eigener Sache zählt nicht. Ist die Befangenheit nicht geklärt, zählt das nur, wenn die Stimme den Ausschlag gibt. -/
theorem io_ausschuss_beschluss :
    let ja : Mitglied := ⟨true, .nein⟩; let nein : Mitglied := ⟨false, .nein⟩; let eigen : Mitglied := ⟨true, .ja⟩; let unklar : Mitglied := ⟨true, .offen⟩
    beschlossen [ja, ja, ja, nein, nein] = .ja ∧ beschlossen [ja, ja, nein, nein, nein] = .nein ∧ beschlossen [ja, ja, nein, nein] = .nein ∧ beschlossen [ja, ja, eigen, nein, nein] = .nein ∧ beschlossen [ja, ja, eigen] = .ja ∧ beschlossen [ja, eigen, eigen] = .nein ∧
    beschlossen [ja, ja, unklar, nein, nein] = .offen ∧ beschlossen [ja, ja, ja, unklar, nein] = .ja ∧ beschlossen [ja, unklar, nein, nein] = .nein ∧ beschlossen [ja, ja, ⟨false, .offen⟩, nein, nein] = .nein := by
  decide

/-- § 89 Abs 3 Satz 5 mit 8 Ob 2116/96a: Ist es seine eigene Sache? `selbst`: Es wird Vertragspartner, bekommt einen Vorteil oder wird von einer Pflicht frei. `beteiligung`: Anteil an der Gesellschaft, die den Vertrag schließt, `anteil`: Anteil an allen Insolvenzforderungen, beides in Promille.
    * @key p89/abs3/satz5 -/
def eigeneSache (selbst : Bool) (beteiligung anteil : Nat) : Wertung :=
  if selbst || decide (anteil < beteiligung) then .ja else if beteiligung = 0 then .nein else .offen

/-- 20 Prozent am Käufer, aber nur 5 Prozent der Forderungen: befangen. Umgekehrt offen. -/
theorem io_ausschuss_befangen :
    eigeneSache false 200 50 = .ja ∧ eigeneSache false 50 200 = .offen ∧ eigeneSache false 50 50 = .offen ∧ eigeneSache false 0 50 = .nein ∧ eigeneSache true 0 50 = .ja := by
  decide

/-! ## Einberufung (§ 89 Abs 3) -/

/-- § 89 Abs 3 Satz 2: Muss der Ausschuss auf Antrag einberufen werden? `antragsteller` von `mitglieder`. Ein einzelnes Mitglied kann es beantragen; zwingend ist die Einberufung erst bei einer Mehrheit.
    * @key p89/abs3/satz2 -/
def einzuberufen (mitglieder antragsteller : Nat) : Ausgang := if mitglieder < 2 * antragsteller then .besteht else .nichtGeregelt

/-- § 89 Abs 3 Satz 1 mit § 117 Abs 1: Ist auch der Schuldner von der Sitzung zu verständigen?
    * @key p89/abs3/satz1 -/
def schuldnerVerstaendigen : Vorhaben → Ausgang
  | .keines => .nichtGeregelt
  | .unternehmen | .gesamtesVermoegen | .liegenschaft => .besteht

/-- Drei von fünf können die Sitzung erzwingen. Der Schuldner ist bei jedem Geschäft nach § 117 zu verständigen. -/
theorem io_ausschuss_einberufung :
    einzuberufen 5 3 = .besteht ∧ einzuberufen 5 2 = .nichtGeregelt ∧ einzuberufen 4 2 = .nichtGeregelt ∧ einzuberufen 3 1 = .nichtGeregelt ∧ schuldnerVerstaendigen .unternehmen = .besteht ∧ schuldnerVerstaendigen .gesamtesVermoegen = .besteht ∧ schuldnerVerstaendigen .liegenschaft = .besteht ∧ schuldnerVerstaendigen .keines = .nichtGeregelt := by
  decide

/-! ## Pflichten der Mitglieder (§ 89 Abs 1, 2 und 5) -/

/-- Wie ein Mitglied etwas aus der Masse kauft, selbst oder durch andere. -/
inductive Kaufweg where
  /-- Übernahmsantrag. -/
  | uebernahmsantrag
  /-- Öffentliche Versteigerung. -/
  | versteigerung
  /-- Anders, vor allem durch Vertrag mit dem Verwalter. -/
  | freihaendig
  deriving DecidableEq, Repr

/-- § 89 Abs 2 Satz 1: Darf das Mitglied so kaufen? `genehmigt`: Die Gläubigerversammlung hat zugestimmt.
    * @key p89/abs2/satz1
    * @nicht-modelliert p89/abs1/satz1: Überwachung und Unterstützung des Verwalters.
    * @nicht-modelliert p89/abs1/satz2: Kassenprüfung durch wenigstens zwei Mitglieder. -/
def darfKaufen (w : Kaufweg) (genehmigt : Bool) : Ausgang := if w ≠ .freihaendig || genehmigt then .besteht else .ausgeschlossen

/-- Mitbieten bei der Versteigerung geht immer, der Kauf unter der Hand nur mit Zustimmung der Gläubigerversammlung. -/
theorem io_ausschuss_erwerb :
    darfKaufen .versteigerung false = .besteht ∧ darfKaufen .uebernahmsantrag false = .besteht ∧ darfKaufen .freihaendig false = .ausgeschlossen ∧ darfKaufen .freihaendig true = .besteht := by
  decide

/-- § 89 Abs 2 Satz 2: Haftet das Mitglied einem Beteiligten? `pflichtwidrig`: auch der verbotene Kauf. `verursacht`: Daraus ist diesem Beteiligten ein Vermögensnachteil entstanden.
    * @key p89/abs2/satz2 -/
def haftet (pflichtwidrig verursacht : Wertung) : Ausgang := folgeWenn (pflichtwidrig.und verursacht)

/-- Pflichtverletzung und Schaden, beides muss feststehen. -/
theorem io_ausschuss_haftung : haftet .ja .ja = .besteht ∧ haftet .ja .nein = .nichtGeregelt ∧ haftet .nein .ja = .nichtGeregelt ∧ haftet .ja .offen = .offen := by
  decide

/-- Was ein Mitglied verlangt. -/
inductive Verlangen where
  /-- Lohn für die gewöhnliche Tätigkeit. -/
  | belohnung
  /-- Ersatz von Auslagen. -/
  | auslagen (notwendig : Wertung)
  /-- Vergütung für besonders übertragene Geschäfte. `genehmigt`: vom Insolvenzgericht. -/
  | besonderesGeschaeft (genehmigt : Bool)
  deriving DecidableEq, Repr

/-- § 89 Abs 5: Steht ihm das zu?
    * @key p89/abs5/satz1
    * @key p89/abs5/satz2
    * @nicht-modelliert p89/abs4: Minderheitsbericht an das Gericht. -/
def gebuehrt : Verlangen → Ausgang
  | .belohnung => .ausgeschlossen
  | .auslagen n => folgeWenn n
  | .besonderesGeschaeft genehmigt => if genehmigt then .besteht else .ausgeschlossen

/-- Kein Lohn, nur notwendige Auslagen und genehmigte Sonderaufgaben. -/
theorem io_ausschuss_belohnung :
    gebuehrt .belohnung = .ausgeschlossen ∧ gebuehrt (.auslagen .ja) = .besteht ∧ gebuehrt (.auslagen .nein) = .nichtGeregelt ∧ gebuehrt (.besonderesGeschaeft true) = .besteht ∧ gebuehrt (.besonderesGeschaeft false) = .ausgeschlossen := by
  decide

/-! ## Aufhebung durch das Gericht (§ 95) -/

/-- § 95 Abs 2: Hat das Gericht den Beschluss an diesem Tag noch aufzuheben? `mitteilung`: Tag, an dem er dem Gericht mitgeteilt wurde. `gegenInteresse`: Er widerspricht dem gemeinsamen Interesse der Insolvenzgläubiger. `andererGrund`: ein gleich gewichtiger Grund. `none`: Beschluss vor dem 1. Juli 2002, als es die Frist noch nicht gab.
    * @key p95/abs2
    * @nicht-modelliert p95/abs1: Der Verwalter muss die Beschlüsse des Ausschusses dem Gericht unverzüglich mitteilen. -/
def aufheben (beschluss mitteilung tag : Datum) (gegenInteresse andererGrund : Wertung) : Option Ausgang :=
  if Datum.lt beschluss ⟨2002, 7, 1⟩ then none else some <|
  let frist := (Ende.aus (beschluss.plusTage 8).toTag (tagesfristEnde (argKalender .offen) mitteilung.toTag 8)).rechtzeitig tag.toTag
  match frist with
  | .nein => .ausgeschlossen
  | .ja => folgeWenn (gegenInteresse.oder andererGrund)
  | .offen => folgeWenn (Wertung.offen.und (gegenInteresse.oder andererGrund))

/-- Beschluss am Montag, 1. März 2027, Mitteilung am 3. März: Bis 9. März muss das Gericht eingreifen, bis 11. März ist es offen, danach ist es zu spät. Für Beschlüsse vor dem 1. Juli 2002 rechnet das Modell nicht. -/
theorem io_beschluss_aufhebung :
    let a := aufheben ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩
    a ⟨2027, 3, 9⟩ .ja .nein = some .besteht ∧ a ⟨2027, 3, 9⟩ .nein .ja = some .besteht ∧ a ⟨2027, 3, 9⟩ .nein .nein = some .nichtGeregelt ∧ a ⟨2027, 3, 9⟩ .offen .nein = some .offen ∧ a ⟨2027, 3, 10⟩ .ja .nein = some .offen ∧ a ⟨2027, 3, 10⟩ .nein .nein = some .nichtGeregelt ∧ a ⟨2027, 3, 11⟩ .ja .nein = some .offen ∧ a ⟨2027, 3, 12⟩ .ja .ja = some .ausgeschlossen ∧
    aufheben ⟨2002, 6, 30⟩ ⟨2002, 6, 30⟩ ⟨2002, 7, 1⟩ .ja .nein = none ∧ aufheben ⟨2002, 7, 1⟩ ⟨2002, 7, 1⟩ ⟨2002, 7, 2⟩ .ja .nein = some .besteht := by
  decide +kernel

/-- § 95 Abs 3: Kann das Gericht den Beschluss durch eine andere Verfügung ersetzen?
    * @key p95/abs3 -/
def ersetzen (dringend offenbarerNachteil : Wertung) : Ausgang := folgeWenn (dringend.und offenbarerNachteil)

/-- Nur, wenn es eilt und ein offenbarer Nachteil droht. -/
theorem io_beschluss_ersatz : ersetzen .ja .ja = .besteht ∧ ersetzen .ja .nein = .nichtGeregelt ∧ ersetzen .nein .ja = .nichtGeregelt ∧ ersetzen .offen .ja = .offen := by
  decide

/-- Wer sich gegen einen Beschluss wendet. -/
inductive Person where
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Ein Mitglied des Gläubigerausschusses. `eigeneSache`: Es durfte nicht mitstimmen. -/
  | mitglied (eigeneSache : Bool)
  /-- Ein einzelner Gläubiger. -/
  | glaeubiger
  /-- Der Schuldner. -/
  | schuldner
  deriving DecidableEq, Repr

/-- § 95 Abs 2: Kann diese Person die Aufhebung beantragen, sodass das Gericht darüber entscheiden muss?
    * @key p95/abs2 -/
def antragsrecht : Person → Ausgang
  | .verwalter | .mitglied _ => .besteht
  | .glaeubiger | .schuldner => .nichtGeregelt

/-- RS0081665, RS0102114, RS0103953: Kann diese Person gegen den Beschluss des Gerichts nach § 95 Rekurs erheben? `verwertung`: Es geht um eine Angelegenheit der §§ 116, 117. -/
def rekurs (verwertung : Bool) (p : Person) : Ausgang :=
  if !verwertung then .offen else match p with
    | .glaeubiger | .mitglied true => .ausgeschlossen
    | .schuldner | .verwalter | .mitglied false => .besteht

/-- Antrag: Verwalter und Mitglieder. Rekurs bei Verkäufen: auch der Schuldner, aber weder der einzelne Gläubiger noch ein befangenes Mitglied. Bei anderen Beschlüssen ist es offen. -/
theorem io_beschluss_antrag_rekurs :
    antragsrecht .verwalter = .besteht ∧ antragsrecht (.mitglied true) = .besteht ∧ antragsrecht (.mitglied false) = .besteht ∧ antragsrecht .glaeubiger = .nichtGeregelt ∧ antragsrecht .schuldner = .nichtGeregelt ∧
    rekurs true .schuldner = .besteht ∧ rekurs true .verwalter = .besteht ∧ rekurs true (.mitglied false) = .besteht ∧ rekurs true (.mitglied true) = .ausgeschlossen ∧ rekurs true .glaeubiger = .ausgeschlossen ∧ rekurs false .schuldner = .offen ∧ rekurs false .verwalter = .offen ∧ rekurs false .glaeubiger = .offen ∧ rekurs false (.mitglied true) = .offen ∧ rekurs false (.mitglied false) = .offen := by
  decide

end AustrianLawLean.IO.AusschussBeschluesse
