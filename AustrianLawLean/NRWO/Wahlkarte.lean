import AustrianLawLean.AVG.Fristen

/-!
# Nationalratswahl: Wahlkarte und Briefwahl (§§ 38, 39 und 60 NRWO 1992)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Gesetzesnummer `10001199`): § 38 (`NOR40250833`), § 39
(`NOR40250834`), § 60 (`NOR40250843`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 38 Abs 1 NRWO 1992: „(1) Wahlberechtigte, die voraussichtlich am Wahltag verhindert sein werden, ihre Stimme vor der
zuständigen Wahlbehörde abzugeben, etwa wegen Ortsabwesenheit, aus gesundheitlichen Gründen oder wegen Aufenthalts im
Ausland, haben Anspruch auf Ausstellung einer Wahlkarte.“

§ 39 Abs 1 NRWO 1992: „Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Behörde
einlangen. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, gestellt werden.
Ebenfalls bis zum letztgenannten Zeitpunkt kann ein Antrag schriftlich gestellt werden, wenn eine persönliche Übergabe
der Wahlkarte an eine vom Antragsteller bevollmächtigte Person möglich ist.“

§ 39 Abs 7 NRWO 1992: „(7) Duplikate für abhanden gekommene Wahlkarten dürfen von der Gemeinde nicht ausgefolgt
werden.“

§ 60 Abs 3 NRWO 1992: „Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn 1. die eidesstattliche Erklärung auf
der Wahlkarte nicht oder nachweislich nicht durch den Wahlberechtigten abgegeben wurde, 2. die Wahlkarte nicht
zugeklebt ist“.

## Geltungsbeginn

§§ 38, 39 und 60 in der geltenden Fassung gelten ab 1. Jänner 2024 (Wahlrechtsänderungsgesetz 2023, § 129 Abs 14).
Die Funktionen mit Wahltag geben für frühere Wahltage `none`.

## Fristen

§ 123 Abs 1: Sonn- und Feiertage hindern den Fristablauf nicht. Die Tage werden deshalb ohne Verschiebung gerechnet.
Uhrzeiten sind Minuten seit Mitternacht. Ob „bis … 12.00 Uhr“ und „17.00 Uhr“ die volle Minute noch einschließen, ist
offen (`none`; dieselbe Frage zu 17 Uhr beim Bundespräsidentenwahlgesetz: Issue #766).

## Rechtsprechung

Abfrage im VfGH zu „NRWO §60“: 0 Rechtssätze (25. 12. 2026); zu §§ 38, 39 nicht abgefragt.

## Befunde

* **Ein telefonischer Antrag und ein Antrag durch einen Vertreter, auch einen Erwachsenenvertreter, zählen nie**.
* **Für eine verlorene Wahlkarte gibt es keinen Ersatz; für eine verschriebene darf die Gemeinde ein Duplikat
  ausstellen**, wenn sie nicht zugeklebt, die Erklärung nicht unterschrieben und sie zurückgegeben ist.
* **Für eine Briefwahlkarte zählt das Einlangen, nicht der Poststempel**.

## Nicht modelliert

* Die Angabe des Grundes im Antrag (§ 39 Abs 1) und die Öffnungszeiten der Wahllokale bei der Abgabe (§ 60).

* Die Glaubhaftmachung der Identität und die Register (§ 39 Abs 1 Sätze 8 bis 11), der Inhalt des Antrags im Fall
  des § 38 Abs 2 und die Verständigungen (§ 39 Abs 2, 6, 8, 9; § 40): Pflichten der Gemeinden.
* Die Aufmachung der Wahlkarte und die Beilagen (§ 39 Abs 3 und 4; Anlagen 3 und 8).
* Ob jemand ‚voraussichtlich verhindert‘ ist oder ob die Wahlkarte unversehrt ist (§ 60 Abs 3 Z 3): Eingaben.
* § 40 Abs 6 (Frist für vorsortierte Wahlkarten) als Ausnahme von § 60 Abs 3 Z 5: Eingabe `vorab`.
* @nicht-modelliert 10001199/p38/abs3: Pflicht, auf den Besuch der besonderen Wahlbehörde rechtzeitig zu verzichten; ohne Frist und Folge.
* @nicht-modelliert 10001199/p39/abs2: Verständigung der Auslandsösterreicher durch die Gemeinde.
* @nicht-modelliert 10001199/p39/abs3: Aufmachung der Wahlkarte und Versorgung der Behörden mit Formularen.
* @nicht-modelliert 10001199/p39/abs4: Beilagen, Schriftgrößen und Schablonen.
* @nicht-modelliert 10001199/p39/abs6: Empfangsbestätigungen und Wahlakt.
* @nicht-modelliert 10001199/p39/abs8: Abholung hinterlegter Wahlkarten durch die Behörden, Vernichtung im Ausland.
* @nicht-modelliert 10001199/p39/abs9: Pflicht zur Verständigung bei Ablehnung, ohne Frist in Zahlen.
* @nicht-modelliert 10001199/p60/abs1: Beschreibt die Briefwahl und dass sie sofort nach Erhalt möglich ist; keine Grenze.
* @nicht-modelliert 10001199/p60/abs4/satz1-4: Erfassung, Verwahrung und Weitergabe durch die Behörden.
* @nicht-modelliert 10001199/p60/abs4/satz6: Verrechnung der Portokosten.
* @nicht-modelliert 10001199/p60/abs5: Weitergabe an die Sprengelwahlbehörden am Wahltag.
* @nicht-modelliert 10001199/p39/abs1/satz8: Glaubhaftmachung der Identität beim mündlichen Antrag.
* @nicht-modelliert 10001199/p39/abs1/satz9: Glaubhaftmachung der Identität beim schriftlichen Antrag.
* @nicht-modelliert 10001199/p39/abs1/satz10: Ermächtigung der Gemeinde zur Prüfung der Ausweisnummer.
* @nicht-modelliert 10001199/p39/abs1/satz11: Ermächtigung der Gemeinde zur Registerabfrage.
* @nicht-modelliert 10001199/p39/abs1/satz12: Inhalt des Antrags im Fall des § 38 Abs 2 (Ersuchen um Besuch, Räumlichkeiten).
* @nicht-modelliert 10001199/p39/abs1/satz13: Behördliche Bestätigung bei Antragstellern in öffentlichem Gewahrsam.
* @nicht-modelliert 10001199/p39/abs5/satz1: Einleitungssatz zur Ausfolgung; gerechnet sind die Z 2 und 4.
* @nicht-modelliert 10001199/p39/abs5/z1: Übernahmebestätigung bei persönlicher Ausfolgung: Pflicht ohne Rechenregel.
* @nicht-modelliert 10001199/p39/abs5/z3: Übernahmebestätigung bei Überbringung durch Boten.
* @nicht-modelliert 10001199/p39/abs5/z5: Vorgehen nach dem Zustellgesetz bei Boten und Vertretungsbehörden.
* @nicht-modelliert 10001199/p39/abs5/z6: Übernahmebestätigung beim Abholen und bei Bevollmächtigten.
* @nicht-modelliert 10001199/p39/abs5/z7: Verbot der sofortigen Mitnahme durch den Boten: Verhaltenspflicht.
* @nicht-modelliert 10001199/p60/abs2/satz1: Ablauf der Stimmabgabe (Stimmzettel in das Wahlkuvert); die Folgen von Mängeln stehen in `gruende`.
* @nicht-modelliert 10001199/p60/abs2/satz2: Eidesstattliche Erklärung; ihr Fehlen ist Nichtigkeitsgrund in `gruende`.
* @nicht-modelliert 10001199/p60/abs2/satz3: Verschließen der Wahlkarte; das Fehlen ist Nichtigkeitsgrund in `gruende`.
* @nicht-modelliert 10001199/p60/abs2/satz5: Abgabe durch Überbringer ist zulässig: ohne Rechenregel.
* @nicht-modelliert 10001199/p60/abs2/satz8: Der Bund trägt die Portokosten.
* @nicht-modelliert 10001199/p60/abs6: Entgegennahme durch die Bezirkswahlbehörde von 8 bis 17 Uhr: Organisation; die Frist selbst steht in Abs 3 Z 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39, 60 NRWO 1992: Wahlkarte und Briefwahl | `nrwo_antrag_grenzen`, `post_zusage_grenzen`

namespace AustrianLawLean.NRWO.Wahlkarte

/-- Geltung der heutigen Fassungen: 1. Jänner 2024, als Tageszahl. -/
def geltungsbeginn : Nat := AVG.Fristen.tagNr 2024 1 1

/-- § 38 Abs 1 und 2: Anspruch bei voraussichtlicher Verhinderung, oder wenn der Besuch des Wahllokals wegen
    Einschränkung der Mobilität oder Haft unmöglich ist, die besondere Wahlbehörde gewünscht ist und weder § 72 noch
    § 74 in Betracht kommt.
    @key 10001199/p38/abs1
    @key 10001199/p38/abs2 -/
def anspruch (verhindert lokalUnmoeglich besondereBehoerdeGewuenscht paragraph72oder74 : Bool) : Bool :=
  verhindert || (lokalUnmoeglich && besondereBehoerdeGewuenscht && !paragraph72oder74)

/-- Wie der Antrag gestellt wird. -/
inductive Form where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- Zeitpunkt: Tag (Tageszahl) und Minute seit Mitternacht. -/
structure Zeitpunkt where
  tag : Nat
  minute : Nat
  deriving DecidableEq, Repr

/-- „Bis … 12.00 Uhr“ bzw. „17.00 Uhr“ an einem Tag: davor ja, danach nein, die volle Minute offen. -/
def bisUhr (frist : Zeitpunkt) (t : Zeitpunkt) : Option Bool :=
  if t.tag < frist.tag then some true
  else if frist.tag < t.tag then some false
  else if t.minute < frist.minute then some true
  else if frist.minute < t.minute then some false
  else none

/-- § 39 Abs 1: ob der Antrag rechtzeitig und in zulässiger Form gestellt ist. `uebergabeAnBevollmaechtigte`:
    eine persönliche Übergabe an eine bevollmächtigte Person ist möglich; `vertreter`: nicht der Wahlberechtigte
    selbst beantragt; `ausschreibung`: Tag der Wahlausschreibung. `none` für Wahltage vor 2024 und in der Minute
    12:00. Die Angabe des Grundes, die der Antrag verlangt, ist nicht geprüft.
    @key 10001199/p39/abs1/satz1-7 -/
def antragRechtzeitig (wahltag ausschreibung : Nat) (form : Form) (t : Zeitpunkt)
    (uebergabeAnBevollmaechtigte vertreter : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else if form = .telefonisch || vertreter || t.tag < ausschreibung then some false
  else
    let mittags : Zeitpunkt := ⟨wahltag - 2, 720⟩
    match form with
    | .muendlich => bisUhr mittags t
    | .schriftlich =>
        if t.tag ≤ wahltag - 4 then some true
        else if uebergabeAnBevollmaechtigte then bisUhr mittags t else some false
    | .telefonisch => some false

/-- § 39 Abs 7: Ein Duplikat darf die Gemeinde (kein Anspruch) nur für eine unbrauchbar gewordene, zurückgegebene Wahlkarte, die noch nicht
    zugeklebt und deren Erklärung noch nicht unterschrieben ist, ausstellen, nie für eine abhanden gekommene.
    @key 10001199/p39/abs7 -/
def duplikat (abhanden unbrauchbar zugeklebt unterschrieben zurueckgegeben : Bool) : Bool :=
  !abhanden && unbrauchbar && !zugeklebt && !unterschrieben && zurueckgegeben

/-- § 39 Abs 5 Z 2 und 4: ob eine per Post versendete Wahlkarte eingeschrieben zu senden ist. Personen mit Behandlungs-
    oder Pflegebedarf in den Einrichtungen des § 72 Abs 1 (`pflege`) immer, andere nicht bei mündlichem Antrag,
    qualifizierter elektronischer Signatur oder amtswegiger Ausstellung.
    @key 10001199/p39/abs5/z2
    @key 10001199/p39/abs5/z4 -/
def eingeschrieben (pflege muendlich qualifizierteSignatur amtswegig : Bool) : Bool :=
  pflege || !(muendlich || qualifizierteSignatur || amtswegig)

/-- Die Nichtigkeitsgründe des § 60 Abs 3. -/
inductive Grund where
  | erklaerung | nichtZugeklebt | beschaedigt | datenUnkenntlich | verspaetet | keinKuvert | falschesKuvert
  | mehrereKuverts | kuvertBeschriftet
  deriving DecidableEq, Repr

/-- Was bei der Briefwahl an der Wahlkarte festgestellt wird. Ob das Wahllokal zum Zeitpunkt der Abgabe offen war, wird nicht geprüft. -/
structure Briefkarte where
  /-- Die Erklärung wurde abgegeben, und nicht nachweislich von jemand anderem. -/
  erklaerungDesWaehlers : Bool
  zugeklebt : Bool
  /-- Ein Entnehmen oder Zurücklegen des Kuverts ist nicht ausgeschlossen. -/
  manipulationMoeglich : Bool
  datenErkennbar : Bool
  /-- Einlangen bei einer Bezirkswahlbehörde oder Abgabe in einem Wahllokal. -/
  eingelangt : Zeitpunkt
  /-- Die Wahlkarte ist nach § 40 Abs 6 vorab erfasst (Z 5 gilt nicht). -/
  vorab : Bool
  /-- Zahl der Kuverts in der Wahlkarte, die Wahlkuverts nach § 64 Abs 1 sind. -/
  wahlkuverts : Nat
  /-- Andere Kuverts in der Wahlkarte. -/
  andereKuverts : Nat
  kuvertBeschriftet : Bool
  deriving DecidableEq, Repr

/-- § 60 Abs 2 Satz 4 und Abs 3 Z 5: Einlangen oder Abgabe spätestens am Wahltag, 17.00 Uhr (die Öffnungszeiten des Wahllokals
    sind nicht geprüft).
    @key 10001199/p60/abs2/satz4 -/
def rechtzeitig (wahltag : Nat) (k : Briefkarte) : Option Bool :=
  if k.vorab then some true else bisUhr ⟨wahltag, 17 * 60⟩ k.eingelangt

/-- Die feststehenden Gründe außer der Verspätung.
    @key 10001199/p60/abs3/z1-4
    @key 10001199/p60/abs3/z6-9 -/
def gruende (k : Briefkarte) : List Grund :=
  [(!k.erklaerungDesWaehlers, Grund.erklaerung), (!k.zugeklebt, .nichtZugeklebt), (k.manipulationMoeglich, .beschaedigt),
   (!k.datenErkennbar, .datenUnkenntlich), (k.wahlkuverts == 0 && k.andereKuverts == 0, .keinKuvert),
   (k.wahlkuverts == 0 && k.andereKuverts != 0, .falschesKuvert), (2 ≤ k.wahlkuverts, .mehrereKuverts),
   (k.kuvertBeschriftet, .kuvertBeschriftet)].filterMap fun (b, g) => if b then some g else none

/-- § 60 Abs 3: ob die Stimmabgabe nichtig ist. Steht ein Grund fest, ist sie nichtig, auch wenn die Uhrzeit offen
    ist. `none` sonst bei Einlangen in der Minute 17:00 und für Wahltage vor 2024.
    @key 10001199/p60/abs3/satz1
    @key 10001199/p60/abs3/z5 -/
def nichtig (wahltag : Nat) (k : Briefkarte) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else if !(gruende k).isEmpty then some true
  else (rechtzeitig wahltag k).map (!·)

/-- § 60 Abs 2 Satz 6 und 7: Bei einer Vertretungsbehörde oder österreichischen Einheit im Ausland einlangende
    Wahlkarten sind weiterzuleiten, wenn sie bis zum sechsten Tag vor dem Wahltag einlangen; bei einer
    Vertretungsbehörde außerhalb von EWR und Schweiz bis zum neunten. Für eine Einheit bleibt es beim sechsten Tag.
    @key 10001199/p60/abs2/satz6 -/
def weiterleitungPflicht (wahltag eingelangt : Nat) (vertretungsbehoerde ausserhalbEwrSchweiz : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else some (decide (eingelangt + (if vertretungsbehoerde && ausserhalbEwrSchweiz then 9 else 6) ≤ wahltag))

/-- § 60 Abs 2 Satz 7: Eine später einlangende Wahlkarte darf nur weitergeleitet werden, wenn rechtzeitiges
    Einlangen noch gewährleistet erscheint oder der Wahlberechtigte über das Risiko informiert wird.
    @key 10001199/p60/abs2/satz7 -/
def spaeteWeiterleitungZulaessig (einlangenGewaehrleistet waehlerInformiert : Bool) : Bool :=
  einlangenGewaehrleistet || waehlerInformiert

/-- § 39 Abs 1 letzter Satz: Das Ersuchen um die besondere Wahlbehörde kann nach dem Antrag bis zum zweiten Tag vor
    dem Wahltag, 12.00 Uhr, nachgeholt werden.
    @key 10001199/p39/abs1/satz14 -/
def besuchsersuchenRechtzeitig (wahltag : Nat) (t : Zeitpunkt) : Option Bool :=
  if wahltag < geltungsbeginn then none else bisUhr ⟨wahltag - 2, 720⟩ t

/-- § 60 Abs 4 Satz 5: Wahlkarten, die „bis zum Tag vor dem Wahltag, 9.00 Uhr, im Inland im Postweg versendet worden sind“, sollen nach der
    Vereinbarung mit der Post am Wahltag bis 17.00 Uhr zugestellt werden. `imInland = false`: keine Zusage. Das ist keine Frist für die
    Gültigkeit: Dafür zählt das Einlangen (`rechtzeitig`). `none` in der Minute 9:00 und für Wahltage vor 2024.
    @key 10001199/p60/abs4/satz5 -/
def postZusage (wahltag : Nat) (aufgabe : Zeitpunkt) (imInland : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none else if !imInland then some false else bisUhr ⟨wahltag - 1, 9 * 60⟩ aufgabe

/-- Die Grenzen der Zusage, eine Aufgabe im Ausland und ein Tag vor 2024. -/
theorem post_zusage_grenzen :
    postZusage (AVG.Fristen.tagNr 2024 9 29) ⟨AVG.Fristen.tagNr 2024 9 28, 539⟩ true = some true ∧
    postZusage (AVG.Fristen.tagNr 2024 9 29) ⟨AVG.Fristen.tagNr 2024 9 28, 540⟩ true = none ∧
    postZusage (AVG.Fristen.tagNr 2024 9 29) ⟨AVG.Fristen.tagNr 2024 9 28, 541⟩ true = some false ∧
    postZusage (AVG.Fristen.tagNr 2024 9 29) ⟨AVG.Fristen.tagNr 2024 9 29, 0⟩ true = some false ∧
    postZusage (AVG.Fristen.tagNr 2024 9 29) ⟨AVG.Fristen.tagNr 2024 9 28, 539⟩ false = some false ∧
    postZusage (geltungsbeginn - 1) ⟨0, 0⟩ true = none ∧ postZusage (geltungsbeginn - 1) ⟨0, 0⟩ false = none ∧
    postZusage geltungsbeginn ⟨0, 0⟩ true = some true := by decide

/-- Ein Wahltag nach 2024 für die Beispiele: Sonntag, 29. September 2024. -/
def beispielWahltag : Nat := AVG.Fristen.tagNr 2024 9 29

/-- § 39 Abs 1 an beiden Grenzen: schriftlich bis zum vierten Tag, mündlich bis zum zweiten Tag, 12 Uhr. -/
theorem nrwo_antrag_grenzen :
    antragRechtzeitig beispielWahltag 0 .schriftlich ⟨beispielWahltag - 4, 1439⟩ false false = some true ∧
    antragRechtzeitig beispielWahltag 0 .schriftlich ⟨beispielWahltag - 3, 0⟩ false false = some false ∧
    antragRechtzeitig beispielWahltag 0 .schriftlich ⟨beispielWahltag - 2, 719⟩ true false = some true ∧
    antragRechtzeitig beispielWahltag 0 .muendlich ⟨beispielWahltag - 2, 719⟩ false false = some true ∧
    antragRechtzeitig beispielWahltag 0 .muendlich ⟨beispielWahltag - 2, 720⟩ false false = none ∧
    antragRechtzeitig beispielWahltag 0 .muendlich ⟨beispielWahltag - 2, 721⟩ false false = some false ∧
    antragRechtzeitig beispielWahltag 0 .muendlich ⟨beispielWahltag - 1, 0⟩ false false = some false := by decide

/-- § 39 Abs 1 Satz 2: Telefonisch geht es nie, für jeden Zeitpunkt ab 2024. (Ausgewiesen: Beispiele bzw. unmittelbare Folge der Definition.) -/
theorem antrag_telefon (w a : Nat) (t : Zeitpunkt) (u v : Bool) (h : geltungsbeginn ≤ w) :
    antragRechtzeitig w a .telefonisch t u v = some false := by
  unfold antragRechtzeitig
  simp [show ¬ w < geltungsbeginn by omega]

example : antragRechtzeitig beispielWahltag 0 .telefonisch ⟨beispielWahltag - 30, 0⟩ true false = some false :=
  antrag_telefon _ _ _ _ _ (by decide)

/-- § 39 Abs 1 Satz 3: Auch ein Vertreter kann nicht beantragen. (Ausgewiesen: Beispiele bzw. unmittelbare Folge der Definition.) -/
theorem antrag_vertreter (w a : Nat) (f : Form) (t : Zeitpunkt) (u : Bool) (h : geltungsbeginn ≤ w) :
    antragRechtzeitig w a f t u true = some false := by
  unfold antragRechtzeitig
  simp [show ¬ w < geltungsbeginn by omega]

example : antragRechtzeitig beispielWahltag 0 .schriftlich ⟨beispielWahltag - 30, 0⟩ true true = some false :=
  antrag_vertreter _ _ _ _ _ (by decide)

theorem antrag_vor_ausschreibung :
    antragRechtzeitig beispielWahltag (beispielWahltag - 80) .schriftlich ⟨beispielWahltag - 81, 0⟩ false false =
      some false ∧
    antragRechtzeitig (geltungsbeginn - 1) 0 .schriftlich ⟨0, 0⟩ false false = none := by decide

theorem duplikat_faelle :
    duplikat false true false false true = true ∧ duplikat true true false false true = false ∧
    duplikat false true true false true = false ∧ duplikat false true false true true = false ∧
    duplikat false true false false false = false ∧ duplikat false false false false true = false := by decide

theorem eingeschrieben_faelle :
    eingeschrieben false false false false = true ∧ eingeschrieben false true false false = false ∧
    eingeschrieben false false true false = false ∧ eingeschrieben false false false true = false ∧
    eingeschrieben true true true true = true := by decide

/-- Eine gültige Briefwahlkarte, am Wahltag um 16:59 eingelangt. -/
def beispielKarte : Briefkarte :=
  { erklaerungDesWaehlers := true, zugeklebt := true, manipulationMoeglich := false, datenErkennbar := true,
    eingelangt := ⟨beispielWahltag, 1019⟩, vorab := false, wahlkuverts := 1, andereKuverts := 0,
    kuvertBeschriftet := false }

/-- § 60 Abs 3: Einlangen um 16:59 gilt, um 17:01 nicht, um 17:00 offen; jeder andere Mangel macht nichtig, auch um
    17:00; ein zweites Kuvert neben dem Wahlkuvert steht nicht im Katalog. (Ausgewiesen: Beispiele bzw. unmittelbare Folge der Definition.) -/
theorem brief_faelle :
    nichtig beispielWahltag beispielKarte = some false ∧
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag, 1020⟩ } = none ∧
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag, 1021⟩ } = some true ∧
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag, 1020⟩, zugeklebt := false } =
      some true ∧
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag, 1021⟩, vorab := true } = some false ∧
    nichtig beispielWahltag { beispielKarte with wahlkuverts := 0 } = some true ∧
    nichtig beispielWahltag { beispielKarte with wahlkuverts := 0, andereKuverts := 1 } = some true ∧
    nichtig beispielWahltag { beispielKarte with wahlkuverts := 2 } = some true ∧
    nichtig beispielWahltag { beispielKarte with andereKuverts := 1 } = some false ∧
    nichtig (geltungsbeginn - 1) beispielKarte = none := by decide

theorem weiterleitung_grenzen :
    weiterleitungPflicht beispielWahltag (beispielWahltag - 6) true false = some true ∧
    weiterleitungPflicht beispielWahltag (beispielWahltag - 5) true false = some false ∧
    weiterleitungPflicht beispielWahltag (beispielWahltag - 9) true true = some true ∧
    weiterleitungPflicht beispielWahltag (beispielWahltag - 8) true true = some false ∧
    weiterleitungPflicht beispielWahltag (beispielWahltag - 7) false true = some true ∧
    spaeteWeiterleitungZulaessig false false = false ∧ spaeteWeiterleitungZulaessig false true = true ∧
    besuchsersuchenRechtzeitig beispielWahltag ⟨beispielWahltag - 2, 719⟩ = some true ∧
    besuchsersuchenRechtzeitig beispielWahltag ⟨beispielWahltag - 2, 721⟩ = some false := by decide

example : anspruch true false false false = true ∧ anspruch false true true false = true ∧
    anspruch false true true true = false ∧ anspruch false true false false = false ∧
    anspruch false false true false = false := by decide

end AustrianLawLean.NRWO.Wahlkarte
