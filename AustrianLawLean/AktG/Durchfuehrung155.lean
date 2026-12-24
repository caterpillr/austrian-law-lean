import AustrianLawLean.AktG.Kapitalerhoehung149

/-!
# Aktiengesellschaft: Durchführung der Kapitalerhöhung (§§ 155 bis 158 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 155 (`NOR40109276`), § 156 (`NOR40109277`), § 157 (`NOR12038705`), § 158 (`NOR40130153`). Geltungsbeginn: §§ 155 und 156 1. August 2009, § 157 1. Juli 1996, § 158 1. August 2011. Ältere Fassungen wurden nicht gerechnet.

Zitate:
* **§ 155 AktG:**
  * § 155 Abs 1: „Der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter haben die Durchführung der Erhöhung des Grundkapitals zur Eintragung in das Firmenbuch anzumelden.“
  * § 155 Abs 2 Satz 1: „Für die Anmeldung gelten sinngemäß § 28 Abs. 2, § 28a und § 29 Abs. 1.“
  * § 155 Abs 2 Satz 2: „Durch Gutschrift auf ein Konto des Vorstands (§ 49 Abs. 3) kann die Einzahlung nicht geleistet werden.“
  * § 155 Abs 3 Satz 1: „Der Anmeldung sind beizufügen:“
  * § 155 Abs 3 Z 1: „die Doppelstücke der Zeichnungsscheine und ein vom Vorstand unterschriebenes Verzeichnis der Zeichner, das die auf jeden entfallenden Aktien und die auf sie geleisteten Einzahlungen angibt;“
  * § 155 Abs 3 Z 2: „im Fall der Kapitalerhöhung mit Sacheinlagen die Verträge, die den Festsetzungen nach § 150 zugrunde liegen oder zu ihrer Ausführung geschlossen worden sind;“
  * § 155 Abs 3 Z 3: „eine Berechnung der Kosten, die für die Gesellschaft durch die Ausgabe der neuen Aktien entstehen werden;“
  * § 155 Abs 3 Z 4: „wenn die Erhöhung des Grundkapitals der behördlichen Genehmigung bedarf, die Genehmigungsurkunde.“
  * § 155 Abs 4: „Anmeldung und Eintragung der Durchführung der Erhöhung des Grundkapitals können mit Anmeldung und Eintragung des Beschlusses über die Erhöhung verbunden werden.“
  * § 155 Abs 5: „Die Dokumente sind in Urschrift, Ausfertigung oder öffentlich beglaubigter Abschrift einzureichen und in die Urkundensammlung (§ 12 FBG) aufzunehmen.“
* **§ 156 AktG:**
  * § 156: „Mit der Eintragung der Durchführung der Erhöhung des Grundkapitals ist das Grundkapital erhöht.“
* **§ 157 AktG:**
  * § 157 Satz 1: „In die Veröffentlichung der Eintragung der Durchführung der Erhöhung des Grundkapitals sind außer deren Inhalt der Ausgabebetrag der Aktien, die bei einer Kapitalerhöhung mit Sacheinlagen vorgesehenen Festsetzungen und ein Hinweis auf den Bericht über die Prüfung von Sacheinlagen (§ 150 Abs. 3) aufzunehmen.“
  * § 157 Satz 2: „Bei der Veröffentlichung dieser Festsetzungen genügt die Bezugnahme auf die beim Gericht eingereichten Urkunden.“
* **§ 158 AktG:**
  * § 158 Satz 1: „Die neuen Anteilscheine können vor Eintragung der Durchführung der Erhöhung des Grundkapitals nicht übertragen, neue Aktien können vorher nicht ausgegeben werden.“
  * § 158 Satz 2: „Die vorher ausgegebenen neuen Aktien sind nichtig; für den Schaden aus der Ausgabe sind die Ausgeber den Besitzern als Gesamtschuldner verantwortlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: § 155 (5), § 156 (0), § 157 (0), § 158 (2: RS0049268, RS0049274, zur Einordnung ausgegebener Urkunden, nicht zur vorzeitigen Ausgabe; nicht gerechnet). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 158:** Ob eine am Tag der Eintragung ausgegebene Aktie vorzeitig ist, lässt sich aus Tagen allein nicht sagen; die Funktionen antworten offen.

## Befunde

* **Durchführung anmelden (`beilagen_ag155`, `anmeldung_einlagen_ag155`):** Vorstand und Aufsichtsratsvorsitz melden an, mit Zeichnungsscheinen, Verzeichnis, Kostenrechnung und bei Sacheinlagen den Verträgen. Wie bei der Gründung müssen die eingeforderten Einlagen dem Vorstand frei zur Verfügung stehen, und eine Bank muss das bestätigen.
* **Grundkapital (`grundkapital_ag156`):** Es ist erst erhöht, wenn die Durchführung im Firmenbuch eingetragen ist, nicht schon mit dem Beschluss.
* **Zu früh ausgegeben (`ausgabe_ag158`):** Vor der Eintragung ausgegebene Aktien sind nichtig; die Ausgeber haften den Besitzern.

**Annahmen:** (1) Am Tag des Ereignisses gilt für das Grundkapital schon der neue Stand. (Die Anmeldung nach § 155 Abs 2 rechnet mit den Regeln der Gründung aus `PruefungAnmeldung`, sinngemäß.) (2) Ob eine Sacheinlage vorliegt und eine Genehmigung nötig ist, sind Eingaben.

## Nicht modelliert

* @nicht-modelliert p155/abs4: Die Verbindung der Anmeldungen nach § 151 und § 155 ist eine bloße Erlaubnis ohne Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 155, 156, 157, 158 AktG | `beilagen_ag155`, `grundkapital_ag156`, `veroeffentlichung_ag157`

namespace AustrianLawLean.AktG.Durchfuehrung155

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.Kapitalerhoehung149 (anmelderVollzaehlig)

/-- Erster Tag der gelesenen Fassung des § 157 (BGBl. Nr. 304/1996). -/
def ab157 : Datum := ⟨1996, 7, 1⟩
/-- Erster Tag der gelesenen Fassung des § 158 (BGBl. I Nr. 53/2011). -/
def ab158 : Datum := ⟨2011, 8, 1⟩

/-- Was bei der Anmeldung der Durchführung nach § 155 Abs 2 Satz 1 erfüllt sein oder fehlen kann. -/
structure Anmeldung155 where
  /-- Die Einlagen sind geleistet und zur freien Verfügung (§ 28 Abs 2, § 28a). -/
  einlagen : Ausgang
  /-- Fehlende Angaben nach § 29 Abs 1. -/
  fehlendeAngaben : List AustrianLawLean.AktG.PruefungAnmeldung.Anmeldeangabe29
  /-- Nachweis der freien Verfügung durch Bankbestätigung (§ 29 Abs 1). -/
  nachweis : Ausgang
  /-- Nachweis bezahlter Abgaben, Gebühren und Kosten (§ 29 Abs 1). -/
  kostennachweis : Ausgang
  deriving DecidableEq, Repr

/-- **§ 155 Abs 2 Satz 1:** §§ 28 Abs 2, 28a und 29 Abs 1 gelten sinngemäß. Geringster Ausgabebetrag, Ausgabebetrag, eingeforderter, eingezahlter, für
    Kosten verwendeter und frei verfügbarer Betrag je Aktie in Cent. `none` bei Ausgabebetrag unter dem geringsten.
    * @key p155/abs2/satz1 -/
def anmeldung155 (tag : Datum) (ordnungsgemaessEingezahlt : Bool)
    (geringsterAusgabebetrag ausgabebetrag eingefordert eingezahlt verwendetFuerKosten frei : Nat)
    (sacheinlagenFrei erklaerung angabeAusgabebetrag angabeEingezahlt geburtsdaten vertretungsbefugnis : Bool)
    (bankbestaetigung artNachgewiesen hoeheNachgewiesen : Bool) : Option Anmeldung155 :=
  open AustrianLawLean.AktG.PruefungAnmeldung in
  (bareinlageErfuellt28 tag ordnungsgemaessEingezahlt eingefordert eingezahlt verwendetFuerKosten frei).bind (fun b =>
  (eingeforderterBetragGenuegt28a tag geringsterAusgabebetrag ausgabebetrag eingefordert).bind (fun m =>
  (anmeldungZulaessig28 tag (b && m) sacheinlagenFrei).bind (fun z =>
  (fehlendeAnmeldeangaben29 tag erklaerung angabeAusgabebetrag angabeEingezahlt geburtsdaten vertretungsbefugnis).bind (fun a =>
  (nachweisFreieVerfuegung29 tag bankbestaetigung).bind (fun n =>
  (kostennachweisGenuegt29 tag verwendetFuerKosten artNachgewiesen hoeheNachgewiesen).map (fun k => ⟨z, a, n, k⟩))))))

/-- **§ 155 Abs 2 Satz 2:** Eine Gutschrift auf ein Konto des Vorstands leistet die Einzahlung nicht.
    * @key p155/abs2/satz2 -/
def einzahlungDurchKonto155 (tag : Datum) (aufKontoDesVorstands : Bool) : Option Ausgang :=
  seit fassung2009 tag (ausschlussWenn (Wertung.ofBool aufKontoDesVorstands))

/-- Was der Anmeldung der Durchführung beizufügen ist. -/
inductive Beilage155 where
  | anmelder
  | zeichnungsscheine
  | verzeichnis
  | vertraege
  | kostenrechnung
  | genehmigung
  deriving DecidableEq, Repr

/-- **§ 155 Abs 1 und 3:** Was fehlt. Die Verträge nur bei Sacheinlagen, die Genehmigung nur, wenn die Erhöhung sie braucht.
    * @key p155/abs1
    * @key p155/abs3/satz1
    * @key p155/abs3/z1
    * @key p155/abs3/z2
    * @key p155/abs3/z3
    * @key p155/abs3/z4 -/
def fehlendeBeilagen155 (tag : Datum) (vorstand vorsitzAR scheine verzeichnis mitSacheinlage vertraege kosten genehmigungNoetig genehmigung : Bool) :
    Option (List Beilage155) :=
  seit fassung2009 tag ((if anmelderVollzaehlig vorstand vorsitzAR then [] else [.anmelder]) ++ (if scheine then [] else [.zeichnungsscheine]) ++
    (if verzeichnis then [] else [.verzeichnis]) ++ (if mitSacheinlage && !vertraege then [.vertraege] else []) ++
    (if kosten then [] else [.kostenrechnung]) ++ (if genehmigungNoetig && !genehmigung then [.genehmigung] else []))

/-- **§ 155 Abs 5, § 162 Abs 4:** Urschrift, Ausfertigung oder öffentlich beglaubigte Abschrift (wie § 29 Abs 4, `PruefungAnmeldung.einreichformGenuegt29`).
    * @key p155/abs5 -/
def einreichform155 (tag : Datum) (f : AustrianLawLean.AktG.PruefungAnmeldung.Einreichform29) : Option Ausgang :=
  AustrianLawLean.AktG.PruefungAnmeldung.einreichformGenuegt29 tag f

/-- Das Grundkapital am Tag `tag`: erhöht ab dem Tag des Ereignisses (Eintragung der Durchführung bei § 156, Ausgabe der Bezugsaktien bei § 167),
    sonst das alte. -/
def grundkapitalNachEreignis (alt erhoehung : Nat) (ereignis : Option Datum) (tag : Datum) : Nat :=
  match ereignis with
  | some e => if Datum.le e tag then alt + erhoehung else alt
  | none => alt

/-- **§ 156:** Mit der Eintragung der Durchführung ist das Grundkapital erhöht (nicht schon mit dem Beschluss).
    * @key p156/t1 -/
def grundkapital156 (alt erhoehung : Nat) (durchfuehrungEingetragen : Option Datum) (tag : Datum) : Option Nat :=
  seit fassung2009 tag (grundkapitalNachEreignis alt erhoehung durchfuehrungEingetragen tag)

/-- Was in die Veröffentlichung gehört. -/
inductive Veroeffentlichung157 where
  | inhalt
  | ausgabebetrag
  | festsetzungen
  | hinweisPruefbericht
  deriving DecidableEq, Repr

/-- **§ 157:** Was in der Veröffentlichung der Eintragung der Durchführung fehlt. Bei Sacheinlagen die Festsetzungen (für die die Bezugnahme auf die
    eingereichten Urkunden genügt, Satz 2) und der Hinweis auf den Prüfbericht.
    * @key p157/t1/satz1
    * @key p157/t1/satz2 -/
def fehltInVeroeffentlichung157 (tag : Datum) (inhalt ausgabebetrag mitSacheinlage festsetzungen bezugnahme hinweis : Bool) :
    Option (List Veroeffentlichung157) :=
  seit ab157 tag ((if inhalt then [] else [.inhalt]) ++ (if ausgabebetrag then [] else [.ausgabebetrag]) ++
    (if mitSacheinlage && !(festsetzungen || bezugnahme) then [.festsetzungen] else []) ++
    (if mitSacheinlage && !hinweis then [.hinweisPruefbericht] else []))

/-- Die Folgen einer vorzeitigen Ausgabe. -/
structure Ausgabefolge where
  /-- Die Ausgabe ist unzulässig. -/
  unzulaessig : Ausgang
  /-- Die ausgegebenen Aktien sind nichtig. -/
  nichtig : Ausgang
  /-- Die Ausgeber haften den Besitzern als Gesamtschuldner. -/
  ausgeberHaften : Ausgang
  deriving DecidableEq, Repr

/-- Die gemeinsame Bauart für § 158 und § 164: Vor dem Tag der Eintragung (`ereignis`) ausgegebene Aktien sind nichtig; am Tag der Eintragung ist die
    Reihenfolge nicht bekannt, danach folgt nichts. -/
def vorzeitigeAusgabe (ereignis : Option Datum) (ausgabe : Datum) : Ausgabefolge :=
  match ereignis with
  | none => ⟨.besteht, .besteht, .besteht⟩
  | some e =>
      if Datum.lt ausgabe e then ⟨.besteht, .besteht, .besteht⟩
      else if ausgabe = e then ⟨.offen, .offen, .offen⟩
      else ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩

/-- **§ 158:** Vor der Eintragung der **Durchführung** dürfen die neuen Aktien nicht ausgegeben werden; vorher ausgegebene sind nichtig, die Ausgeber
    haften.
    * @key p158/t1/satz1
    * @key p158/t1/satz2 -/
def ausgabeVorDurchfuehrung158 (durchfuehrungEingetragen : Option Datum) (ausgabe : Datum) : Option Ausgabefolge :=
  seit ab158 ausgabe (vorzeitigeAusgabe durchfuehrungEingetragen ausgabe)

/-- **§ 158 Satz 1:** Können die neuen Anteilscheine übertragen werden? Vor der Eintragung der Durchführung nicht.
    * @key p158/t1/satz1 -/
def uebertragbarkeit158 (durchfuehrungEingetragen : Option Datum) (tag : Datum) : Option Ausgang :=
  seit ab158 tag (match durchfuehrungEingetragen with
    | none => .ausgeschlossen
    | some e => if Datum.lt tag e then .ausgeschlossen else if tag = e then .offen else .nichtGeregelt)

/-! ## Sätze -/

/-- § 155 Abs 2 Satz 1: Ein Viertel eingefordert und frei verfügbar genügt (ohne Aufgeld); weniger eingefordert oder eingezahlt nicht; ohne Erklärung
    fehlt sie; ohne Bankbestätigung fehlt der Nachweis; Kosten sind nach Art und Höhe nachzuweisen. -/
theorem anmeldung_einlagen_ag155 :
    anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 0 25 true true true true true true true true true = some ⟨.nichtGeregelt, [], .nichtGeregelt, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 24 24 0 24 true true true true true true true true true = some ⟨.ausgeschlossen, [], .nichtGeregelt, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 24 0 25 true true true true true true true true true = some ⟨.ausgeschlossen, [], .nichtGeregelt, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 0 25 false true true true true true true true true = some ⟨.ausgeschlossen, [], .nichtGeregelt, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 0 25 true false true true true true false true true = some ⟨.nichtGeregelt, [.erklaerung], .ausgeschlossen, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 5 20 true true true true true true true false true = some ⟨.nichtGeregelt, [], .nichtGeregelt, .ausgeschlossen⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 5 20 true true true true true true true true true = some ⟨.nichtGeregelt, [], .nichtGeregelt, .nichtGeregelt⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 100 25 25 5 20 true true true true true true true true false = some ⟨.nichtGeregelt, [], .nichtGeregelt, .ausgeschlossen⟩ ∧
      anmeldung155 ⟨2027, 1, 1⟩ true 100 99 25 25 0 25 true true true true true true true true true = none := by
  decide

/-- § 155: Alle Beilagen; Verträge nur bei Sacheinlagen, Genehmigung nur wenn nötig. -/
theorem beilagen_ag155 :
    fehlendeBeilagen155 ⟨2027, 1, 1⟩ false false false false true false false true false =
        some [.anmelder, .zeichnungsscheine, .verzeichnis, .vertraege, .kostenrechnung, .genehmigung] ∧
      fehlendeBeilagen155 ⟨2027, 1, 1⟩ true true true true false false true false false = some [] ∧
      einzahlungDurchKonto155 ⟨2027, 1, 1⟩ true = some .ausgeschlossen ∧ einzahlungDurchKonto155 ⟨2027, 1, 1⟩ false = some .nichtGeregelt ∧
      einreichform155 ⟨2027, 1, 1⟩ .einfacheKopie = some .ausgeschlossen ∧ einreichform155 ⟨2027, 1, 1⟩ .urschrift = some .nichtGeregelt := by
  decide

/-- § 156: Am Vortag der Eintragung noch das alte Grundkapital, am Tag der Eintragung das erhöhte; ohne Eintragung das alte. -/
theorem grundkapital_ag156 :
    grundkapital156 1000000 250000 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = some 1000000 ∧
      grundkapital156 1000000 250000 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = some 1250000 ∧
      grundkapital156 1000000 250000 none ⟨2027, 3, 10⟩ = some 1000000 := by
  decide

/-- § 157: Bei Sacheinlagen Festsetzungen (oder Bezugnahme) und Hinweis. -/
theorem veroeffentlichung_ag157 :
    fehltInVeroeffentlichung157 ⟨2027, 1, 1⟩ false false true false false false =
        some [.inhalt, .ausgabebetrag, .festsetzungen, .hinweisPruefbericht] ∧
      fehltInVeroeffentlichung157 ⟨2027, 1, 1⟩ true true true false true true = some [] ∧
      fehltInVeroeffentlichung157 ⟨2027, 1, 1⟩ true true false false false false = some [] := by
  decide

/-- § 158: Vorher ausgegeben ist nichtig, am selben Tag offen, danach folgt nichts. -/
theorem ausgabe_ag158 :
    ausgabeVorDurchfuehrung158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = some ⟨.besteht, .besteht, .besteht⟩ ∧
      ausgabeVorDurchfuehrung158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = some ⟨.offen, .offen, .offen⟩ ∧
      ausgabeVorDurchfuehrung158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 11⟩ = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
      ausgabeVorDurchfuehrung158 none ⟨2027, 3, 11⟩ = some ⟨.besteht, .besteht, .besteht⟩ ∧
      uebertragbarkeit158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = some .ausgeschlossen ∧
      uebertragbarkeit158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = some .offen ∧
      uebertragbarkeit158 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 11⟩ = some .nichtGeregelt ∧
      uebertragbarkeit158 none ⟨2027, 3, 11⟩ = some .ausgeschlossen := by
  decide

/-- §§ 155 und 156 gelten ab 1. August 2009, § 157 ab 1. Juli 1996, § 158 ab 1. August 2011. -/
theorem geltungstage_ag155 :
    grundkapital156 1 1 none ⟨2009, 7, 31⟩ = none ∧ grundkapital156 1 1 none ⟨2009, 8, 1⟩ = some 1 ∧
      fehltInVeroeffentlichung157 ⟨1996, 6, 30⟩ true true false false false false = none ∧
      fehltInVeroeffentlichung157 ⟨1996, 7, 1⟩ true true false false false false = some [] ∧
      ausgabeVorDurchfuehrung158 none ⟨2011, 7, 31⟩ = none ∧ uebertragbarkeit158 none ⟨2011, 7, 31⟩ = none := by
  decide

/-- § 158 gilt in der gelesenen Fassung schon am 1. August 2011. -/
theorem erster_geltungstag_ag158 : ausgabeVorDurchfuehrung158 none ⟨2011, 8, 1⟩ = some ⟨.besteht, .besteht, .besteht⟩ := by
  decide

end AustrianLawLean.AktG.Durchfuehrung155
