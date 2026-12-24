import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.IO.WirkungEroeffnung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Gläubigerversammlung: Einberufung, Mehrheit und Stimmrecht (§§ 91 bis 94 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 91 (`NOR40236942`), § 91a (`NOR40118478`), § 92 (`NOR40117940`), § 93 (`NOR40117941`), § 94 (`NOR40117942`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 2 (`NOR40236873`, gerechnet in `IO.WirkungEroeffnung`), § 273 (`NOR40118062`).

* **§ 91 Abs 1:** Das Insolvenzgericht beruft die Versammlung ein und leitet sie. Sie ist „insbesondere einzuberufen, wenn es vom Insolvenzverwalter, vom Gläubigerausschuß oder von wenigstens zwei Insolvenzgläubigern, deren Forderungen nach Schätzung des Insolvenzgerichts den vierten Teil der Insolvenzforderungen erreichen, unter Angabe des Verhandlungsgegenstandes beantragt wird“.
* **§ 91 Abs 2 und 3:** Einberufung und Gegenstand sind öffentlich bekannt zu machen, außer eine Versammlung setzt die Fortsetzung mit „Ort, Tag und Stunde“ fest. Über andere Gegenstände „können Beschlüsse nicht gefaßt werden“, ausgenommen über den Antrag auf eine neue Versammlung.
* **§ 91a:** Ist das Unternehmen noch nicht geschlossen, muss es eine Berichtstagsatzung über Fortführung, Schließung oder Sanierungsplan geben, „spätestens 90 Tage nach Eröffnung des Insolvenzverfahrens“.
* **§ 92:** Beschlüsse und Anträge „bedürfen der absoluten Mehrheit der Stimmen, die nach dem Betrag der Forderungen zu berechnen ist“. Es zählen „nur die Stimmen der bei der Gläubigerversammlung erschienenen Insolvenzgläubiger“. „Ein Mitstimmen in eigener Sache ist nur bei Anträgen möglich.“
* **§ 93 Abs 1 und 2:** Festgestellte Forderungen berechtigen zur Abstimmung. Wer ein Pfand hat oder „Gläubiger einer eingetragenen Personengesellschaft im Insolvenzverfahren eines unbeschränkt haftenden Gesellschafters“ ist, stimmt nur mit, „soweit der Gläubiger dies begehrt, und nur für den Teil der Forderung, der voraussichtlich durch die anderweitige Geltendmachung nicht gedeckt ist“.
* **§ 93 Abs 3 und 4:** Ungeprüfte, bestrittene und bedingte Forderungen „nehmen zunächst an der Abstimmung teil“. Nur wenn das Ergebnis davon abhängt, entscheidet das Gericht über die Stimme. „Ein Rechtsmittel gegen die Entscheidung ist unzulässig“.
* **§ 94:** Wer die Forderung erst nach der Eröffnung „durch rechtsgeschäftliche Abtretung erworben“ hat, hat kein Stimmrecht, außer er war dazu schon vorher verpflichtet.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 91 0/0, § 91a 0/4, § 92 0/2, § 93 2/8, § 94 0/1; VwGH und VfGH zur IO: je 0. Alle Rechtssätze der Justiz sind gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 102/21i, 8 Ob 104/08i, 8 Ob 2116/96a.

* **OGH 8 Ob 102/21i, RS0134009** (2022): Der Absonderungsgläubiger muss keinen bestimmten Betrag nennen. Verlangt er »ausdrücklich weniger als den voraussichtlichen Ausfall«, bekommt er nicht mehr, »als er begehrt hat«.
* **OGH 8 Ob 104/08i, RS0124276** (zur KO, zuletzt 2022): Hängt die Entscheidung über das Stimmrecht mit der Abstimmung über einen Zwangsausgleich oder Zahlungsplan zusammen, ist sie »im Bestätigungsverfahren voll überprüfbar«. **RS0124277** (zur KO, 2008): Wessen Forderung festgestellt ist, der stimmt ohne eigene Entscheidung mit.
* **OGH RS0118697** (zur KO, zuletzt 2024): Der Erwerber einer Forderung tritt »grundsätzlich in den Konkursteilnahmeanspruch des vormaligen Gläubigers ein«. § 94 nimmt ihm also nur die Stimme, nicht die Quote.
* **OGH 8 ObS 5/04z, RS0118884** (zur KO, 2004): In der Berichtstagsatzung ist über Fortführung oder Schließung zu beschließen. **RS0118882, RS0120899** (zur KO, 2006): Daran hängen die Fristen des § 25 für die Auflösung von Arbeitsverhältnissen.
* **OGH RS0106827** (zur KO, zuletzt 1999): Das Quorum des § 92 Abs 1 galt auch beim Zahlungsplan. Seit 1. Juli 2010 gibt es dieses Quorum nicht mehr.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Für das Quorum ‚besteht für die Aufrechterhaltung der Bestimmung kein Bedarf mehr‘. Eine Entscheidung über das Stimmrecht ist ‚nur dann zu treffen […], wenn das Abstimmungsergebnis vom strittigen Stimmrecht abhängt‘. Von § 94 werden ‚nur Fälle der rechtsgeschäftlichen Zession erfasst‘.

## Befunde

* **Ein großer Gläubiger allein kann keine Versammlung erzwingen** (`io_versammlung_einberufung`): Es braucht zwei, auch wenn einer 90 Prozent der Forderungen hat.
* **Es zählen Euro, nicht Köpfe, und nur wer kommt** (`io_versammlung_mehrheit`): Seit 2010 genügt ein einziger erschienener Gläubiger.
* **Wer eine Forderung erst im Verfahren kauft, darf nicht mitstimmen** (`io_stimmrecht_abtretung`), wohl aber, wer sie erbt.
* **Über strittige Stimmen entscheidet das Gericht nur, wenn sie den Ausschlag geben** (`io_stimmrecht_entscheidung`); es genügt, das Ergebnis mit und ohne die ganze Stimme zu vergleichen (`io_stimmrecht_teilbetrag`).

## Auslegung

* **Stimmenthaltung** (§ 92 Abs 1): Das Gesetz sagt nicht, ob sie bei der absoluten Mehrheit mitzählt. Hängt das Ergebnis davon ab, bleibt es `offen`; ebenso, ob das Gericht über eine strittige Stimme entscheiden muss, wenn sie nur nach einer der beiden Zählweisen den Ausschlag gibt.
* **Der vierte Teil „erreichen“** (§ 91 Abs 1): Genau ein Viertel genügt.
* **90 Tage** (§ 91a): Sie sind vom Tag der Bekanntmachung und vom folgenden Tag gerechnet, an dem die Eröffnung wirkt (§ 2). Der Tag, um den sich beide unterscheiden, ist `offen`.
* **Verspätete Berichtstagsatzung:** Eine Folge nennt § 91a nicht.
* **Abtretung am Tag der Bekanntmachung** (§ 94): Die Eröffnung wirkt erst am folgenden Tag; die Abtretung ist also noch vorher erfolgt.
* **Bedingte Forderung** (§ 93 Abs 3): Sie stimmt zunächst mit dem vollen Betrag mit.
* **Betrag einer noch strittigen Stimme eines Absonderungsgläubigers:** der begehrte Betrag, höchstens der voraussichtliche Ausfall.

## Zeitlicher Bereich

* §§ 92 bis 94 gelten so, wenn die Tagsatzung nach dem 30. Juni 2010 stattfindet (§ 273 Abs 6), unabhängig vom Tag der Eröffnung. Davor verlangte § 92 Abs 1 nach der Prüfungstagsatzung ein Quorum von zwei Gläubigern mit einem Viertel der Forderungen; für frühere Tagsatzungen antwortet `angenommen` mit `none`.
* § 91a gilt mit diesem Text für Eröffnungen ab 1. Juli 2010 (§ 273 Abs 1); die 90 Tage galten schon davor. § 91 wurde 2021 nur sprachlich angepasst.

## Nicht modelliert

* Die besonderen Mehrheiten beim Sanierungsplan (§§ 143, 147) und das Stimmrecht des Kurators (§ 95a Abs 2, in `IO.Forderungsanmeldung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 bis 94 IO (Gläubigerversammlung: Einberufung, Berichtstagsatzung, Mehrheit, Stimmrecht), OGH 8 Ob 102/21i, 8 Ob 104/08i | `io_versammlung_einberufung`, `io_versammlung_gegenstand`, `io_berichtstagsatzung`, `io_versammlung_mehrheit`, `io_versammlung_eigene_sache`, `io_stimmrecht_betrag`, `io_stimmrecht_abtretung`, `io_stimmrecht_entscheidung`, `io_stimmrecht_teilbetrag`, `io_stimmrecht_rechtsmittel`

namespace AustrianLawLean.IO.Glaeubigerversammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.WirkungEroeffnung (nachEroeffnung wirkungsbeginn)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Einberufung (§§ 91, 91a) -/

/-- § 91 Abs 1: Hat das Gericht auf Antrag eine Versammlung einzuberufen? `glaeubiger`: Forderungen der Insolvenzgläubiger, die sie verlangen, `insgesamt`: alle Insolvenzforderungen, beides nach der Schätzung des Gerichts. `gegenstand`: Der Antrag nennt den Gegenstand der Verhandlung.
    * @key p91/abs1/satz2
    * @nicht-modelliert p91/abs1/satz1: Das Insolvenzgericht beruft die Versammlung ein und leitet sie. -/
def einzuberufen (verwalter ausschuss : Bool) (glaeubiger : List Nat) (insgesamt : Nat) (gegenstand : Bool) : Ausgang :=
  if gegenstand && (verwalter || ausschuss || decide (2 ≤ glaeubiger.length ∧ insgesamt ≤ 4 * glaeubiger.sum)) then .besteht else .nichtGeregelt

/-- Zwei Gläubiger mit zusammen einem Viertel genügen, einer mit 90 Prozent nicht; ohne Gegenstand geht es nie. -/
theorem io_versammlung_einberufung :
    einzuberufen false false [15000, 10000] 100000 true = .besteht ∧ einzuberufen false false [15000, 9999] 100000 true = .nichtGeregelt ∧ einzuberufen false false [90000] 100000 true = .nichtGeregelt ∧ einzuberufen false false [15000, 10000] 100000 false = .nichtGeregelt ∧ einzuberufen true false [] 100000 true = .besteht ∧ einzuberufen false true [] 100000 true = .besteht ∧ einzuberufen true true [] 100000 false = .nichtGeregelt := by
  decide

/-- Wie der Gegenstand angekündigt wurde. -/
inductive Ankuendigung where
  /-- Öffentlich bekannt gemacht, mit dem Gegenstand. -/
  | bekanntgemacht
  /-- In einer Versammlung mit Ort, Tag und Stunde der Fortsetzung festgesetzt. -/
  | fortsetzung
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- § 91 Abs 2 und 3: Kann die Versammlung darüber beschließen? `neueVersammlung`: Es geht nur um den Antrag, eine neue Versammlung einzuberufen.
    * @key p91/abs2/satz1
    * @key p91/abs2/satz2
    * @key p91/abs3 -/
def beschlussfaehigUeber (a : Ankuendigung) (neueVersammlung : Bool) : Ausgang := if a ≠ .keine || neueVersammlung then .besteht else .ausgeschlossen

/-- Ohne Ankündigung geht nur der Antrag auf eine neue Versammlung. -/
theorem io_versammlung_gegenstand :
    beschlussfaehigUeber .bekanntgemacht false = .besteht ∧ beschlussfaehigUeber .fortsetzung false = .besteht ∧ beschlussfaehigUeber .keine false = .ausgeschlossen ∧ beschlussfaehigUeber .keine true = .besteht := by
  decide

/-- § 91a Satz 1: Muss es eine Berichtstagsatzung geben? `geschlossen`: Das Unternehmen ist geschlossen; `none`: Der Schuldner hat keines.
    * @key p91a/t1/satz1
    * @nicht-modelliert p91a/t1/satz2: Verbindung mit der allgemeinen Prüfungstagsatzung.
    * @nicht-modelliert p91a/t1/satz4: Sie kann die erste Gläubigerversammlung ersetzen.
    * @nicht-modelliert p91a/t1/satz5: Bekanntmachung im Edikt oder gesondert. -/
def berichtstagsatzung (geschlossen : Option Bool) : Ausgang := if geschlossen = some false then .besteht else .nichtGeregelt

/-- § 91a Satz 3: Der letzte Tag für die Berichtstagsatzung.
    * @key p91a/t1/satz3 -/
def berichtstagsatzungBis (bekanntmachung : Datum) : Ende := Ende.aus (bekanntmachung.plusTage 90).toTag ((wirkungsbeginn bekanntmachung).plusTage 90).toTag

/-- Bekanntmachung am 1. März 2027: spätestens am 30. oder 31. Mai 2027. -/
theorem io_berichtstagsatzung :
    berichtstagsatzung (some false) = .besteht ∧ berichtstagsatzung (some true) = .nichtGeregelt ∧ berichtstagsatzung none = .nichtGeregelt ∧
    (berichtstagsatzungBis ⟨2027, 3, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 5, 30⟩) = .ja ∧ (berichtstagsatzungBis ⟨2027, 3, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 5, 31⟩) = .offen ∧ (berichtstagsatzungBis ⟨2027, 3, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 6, 1⟩) = .nein := by
  decide +kernel

/-! ## Mehrheit (§ 92) -/

/-- § 92 Abs 1 und 2: Ist der Antrag angenommen? Beträge der Forderungen aller Erschienenen: `dafuer`, `dagegen`, `enthalten`. `none`: Die Tagsatzung war vor dem 1. Juli 2010.
    * @key p92/abs1
    * @key p92/abs2 -/
def angenommen (tagsatzung : Datum) (dafuer dagegen enthalten : Nat) : Option Wertung :=
  if Datum.lt tagsatzung ⟨2010, 7, 1⟩ then none
  else if dagegen + enthalten < dafuer then some .ja else if dagegen < dafuer then some .offen else some .nein

/-- Mehr als die Hälfte der vertretenen Euro. Gleichstand genügt nicht. Entscheiden die Enthaltungen, ist es offen. Vor dem 1. Juli 2010 rechnet das Modell nicht. -/
theorem io_versammlung_mehrheit :
    let a := angenommen ⟨2027, 3, 1⟩
    a 50001 50000 0 = some .ja ∧ a 50000 50000 0 = some .nein ∧ a 40000 50000 0 = some .nein ∧ a 100 0 0 = some .ja ∧ a 50000 30000 20000 = some .offen ∧ a 50001 30000 20000 = some .ja ∧ a 0 0 0 = some .nein ∧
    angenommen ⟨2010, 6, 30⟩ 2 1 0 = none ∧ angenommen ⟨2010, 7, 1⟩ 2 1 0 = some .ja := by
  decide

/-- § 92 Abs 3: Darf ein stimmberechtigter Gläubiger hier mitstimmen? `antrag`: Die Versammlung stellt nur einen Antrag, sie beschließt nicht selbst.
    * @key p92/abs3 -/
def mitstimmen (eigeneSache : Wertung) (antrag : Bool) : Ausgang :=
  if antrag then .besteht else match eigeneSache with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- In eigener Sache nur bei Anträgen. -/
theorem io_versammlung_eigene_sache :
    mitstimmen .ja false = .ausgeschlossen ∧ mitstimmen .ja true = .besteht ∧ mitstimmen .nein false = .besteht ∧ mitstimmen .offen false = .offen ∧ mitstimmen .offen true = .besteht := by
  decide

/-! ## Stimmrecht (§§ 93, 94) -/

/-- Was ein Gläubiger verlangt, der ein Pfand hat oder dem im Insolvenzverfahren eines unbeschränkt haftenden Gesellschafters auch die Personengesellschaft haftet. -/
inductive Begehren where
  /-- Kein Stimmrecht. -/
  | keines
  /-- Ein Stimmrecht, ohne einen Betrag zu nennen. -/
  | ohneBetrag
  /-- Ein Stimmrecht für diesen Betrag. -/
  | betrag (n : Nat)
  deriving DecidableEq, Repr

/-- § 93 Abs 1 und 2: Mit welchem Betrag stimmt der Gläubiger mit? `anderweitig`: `none`, wenn er weder ein Pfand hat noch Gläubiger einer eingetragenen Personengesellschaft ist, für die der insolvente Gesellschafter unbeschränkt haftet; sonst sein Begehren und der Teil der Forderung, der voraussichtlich aus dem Pfand oder von der Gesellschaft gedeckt ist.
    * @key p93/abs1
    * @key p93/abs2 -/
def stimmbetrag (forderung : Nat) (anderweitig : Option (Begehren × Nat)) : Nat :=
  match anderweitig with
  | none => forderung
  | some (.keines, _) => 0
  | some (.ohneBetrag, gedeckt) => forderung - gedeckt
  | some (.betrag n, gedeckt) => min n (forderung - gedeckt)

/-- Bank mit 100.000 Euro Forderung und Pfand für 70.000 Euro: höchstens 30.000 Euro, weniger, wenn sie weniger verlangt, und nichts ohne Verlangen. -/
theorem io_stimmrecht_betrag :
    stimmbetrag 10000000 none = 10000000 ∧ stimmbetrag 10000000 (some (.ohneBetrag, 7000000)) = 3000000 ∧ stimmbetrag 10000000 (some (.betrag 2000000, 7000000)) = 2000000 ∧ stimmbetrag 10000000 (some (.betrag 5000000, 7000000)) = 3000000 ∧ stimmbetrag 10000000 (some (.keines, 7000000)) = 0 ∧ stimmbetrag 10000000 (some (.ohneBetrag, 12000000)) = 0 := by
  decide

/-- Wie der Gläubiger zu seiner Forderung kam. -/
inductive Erwerb where
  /-- Sie stand ihm von Anfang an zu. -/
  | eigene
  /-- Durch Abtretung an diesem Tag. `verpflichtet`: Tag, an dem die Pflicht zur Übernahme entstand. -/
  | abtretung (tag : Datum) (verpflichtet : Option Datum)
  /-- Durch Gesetz, etwa als Erbe oder weil er als Bürge gezahlt hat. -/
  | gesetz
  deriving DecidableEq, Repr

/-- § 94: Hat er als Gläubiger dieser Forderung ein Stimmrecht?
    * @key p94/t1 -/
def stimmrecht (bekanntmachung : Datum) : Erwerb → Ausgang
  | .eigene | .gesetz => .besteht
  | .abtretung tag verpflichtet =>
    if nachEroeffnung bekanntmachung tag && !(verpflichtet.any fun v => !nachEroeffnung bekanntmachung v) then .ausgeschlossen else .besteht

/-- Eröffnung am 1. März 2027 bekannt gemacht: Kauf am 1. März zählt noch, am 2. März nicht mehr, außer die Pflicht dazu bestand schon vorher. -/
theorem io_stimmrecht_abtretung :
    let s := stimmrecht ⟨2027, 3, 1⟩
    s .eigene = .besteht ∧ s .gesetz = .besteht ∧ s (.abtretung ⟨2027, 3, 1⟩ none) = .besteht ∧ s (.abtretung ⟨2027, 3, 2⟩ none) = .ausgeschlossen ∧ s (.abtretung ⟨2027, 5, 1⟩ (some ⟨2027, 2, 1⟩)) = .besteht ∧ s (.abtretung ⟨2027, 5, 1⟩ (some ⟨2027, 3, 2⟩)) = .ausgeschlossen := by
  decide

/-- § 93 Abs 3 und 4: Muss das Gericht über eine strittige Stimme entscheiden? `dafuer`, `dagegen`: die übrigen Stimmen, `strittig`: der Betrag der strittigen Stimme, `enthalten`: Beträge der Enthaltungen, `fuerAntrag`: Sie wurde für den Antrag abgegeben. Verglichen wird das Ergebnis mit und ohne diese Stimme, einmal zählen die Enthaltungen bei der Mehrheit mit, einmal nicht. Gehen die Antworten auseinander, ist es offen.
    * @key p93/abs3
    * @key p93/abs4/satz1 -/
def entscheidungNoetig (dafuer dagegen enthalten strittig : Nat) (fuerAntrag : Bool) : Wertung :=
  let kippt := fun gegen : Nat => (if fuerAntrag then decide (gegen < dafuer + strittig) else decide (gegen + strittig < dafuer)) != decide (gegen < dafuer)
  if kippt dagegen = kippt (dagegen + enthalten) then Wertung.ofBool (kippt dagegen) else .offen

/-- Nur wenn das Ergebnis kippt, in beide Richtungen. Kippt es nur, wenn die Enthaltungen mitzählen oder nur, wenn sie nicht mitzählen, ist es offen. -/
theorem io_stimmrecht_entscheidung :
    let e := entscheidungNoetig
    e 60000 40000 0 10000 true = .nein ∧ e 60000 40000 0 10000 false = .nein ∧ e 60000 40000 0 20000 false = .ja ∧ e 40000 50000 0 10000 true = .nein ∧ e 40000 50000 0 10001 true = .ja ∧
    e 50000 30000 10000 10000 true = .nein ∧ e 50000 30000 20000 10000 true = .offen ∧ e 50000 30000 10000 10000 false = .offen ∧ e 50000 30000 10000 20000 false = .ja ∧ e 40000 50000 10000 20001 true = .ja ∧ e 40000 50000 10000 20000 true = .offen := by
  decide

/-- „ob und inwieweit“: Ist die Entscheidung bei der ganzen strittigen Stimme nicht nötig, dann auch bei keinem Teilbetrag. -/
theorem io_stimmrecht_teilbetrag (d g e s t : Nat) (f : Bool) (h : t ≤ s) (n : entscheidungNoetig d g e s f = .nein) : entscheidungNoetig d g e t f = .nein := by
  cases f <;> simp only [entscheidungNoetig, Wertung.ofBool] at * <;> grind

/-- Wo die Entscheidung über das Stimmrecht angegriffen wird. -/
inductive Angriff where
  /-- Mit einem Rechtsmittel gegen die Entscheidung selbst. -/
  | rechtsmittel
  /-- Mit einem Antrag, sie bei einer späteren Abstimmung zu ändern. -/
  | spaetereAbstimmung
  /-- Im Verfahren über die Bestätigung des Sanierungs- oder Zahlungsplans (RS0124276). -/
  | bestaetigung
  deriving DecidableEq, Repr

/-- § 93 Abs 4 Satz 2 mit 8 Ob 104/08i: Lässt sich die Entscheidung über das Stimmrecht so überprüfen?
    * @key p93/abs4/satz2 -/
def ueberpruefbar : Angriff → Ausgang
  | .rechtsmittel => .ausgeschlossen
  | .spaetereAbstimmung | .bestaetigung => .besteht

/-- Kein Rechtsmittel, aber Änderung bei der nächsten Abstimmung und Prüfung bei der Bestätigung des Plans. -/
theorem io_stimmrecht_rechtsmittel : ueberpruefbar .rechtsmittel = .ausgeschlossen ∧ ueberpruefbar .spaetereAbstimmung = .besteht ∧ ueberpruefbar .bestaetigung = .besteht := by
  decide

end AustrianLawLean.IO.Glaeubigerversammlung
