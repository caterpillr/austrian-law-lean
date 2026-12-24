import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Gläubigerausschuss: Bestellung und Enthebung (§ 88 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 88 (`NOR40118474`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 91 (`NOR40236942`), § 117 (`NOR40181497`).

* **§ 88 Abs 1 Satz 1:** Das Gericht hat dem Insolvenzverwalter „von Amts wegen oder auf Antrag der ersten oder einer späteren zur Verhandlung dieses Gegenstands einberufenen Gläubigerversammlung“ einen „Gläubigerausschuß von drei bis sieben Mitgliedern (hievon eines für die Belange der Arbeitnehmer) beizuordnen, wenn die Eigenart oder der besondere Umfang des Unternehmens des Schuldners dies geboten erscheinen läßt“.
* **§ 88 Abs 1 Satz 2:** Soll das Unternehmen, ein Anteil daran oder das gesamte bewegliche Anlage- und Umlaufvermögen verkauft oder verpachtet werden (§ 117 Abs 1 Z 1 oder 2), ist „stets“ ein Ausschuss beizuordnen.
* **§ 88 Abs 1 Satz 3 bis 5:** Auf Vorschläge ist „wenn tunlich“ Bedacht zu nehmen; Belegschaft und gesetzliche Interessenvertretungen sind, „wenn es rechtzeitig möglich ist, jedenfalls zu vernehmen“. Beiordnung und Namen „sind öffentlich bekannt zu machen“.
* **§ 88 Abs 2:** Mitglied können „auch physische und juristische Personen, die nicht Gläubiger sind, sowie Dienststellen der Gebietskörperschaften“ sein. Jedes Mitglied kann sich „auf eigene Gefahr und Kosten vertreten lassen“.
* **§ 88 Abs 3:** Mitglieder sind „aus wichtigen Gründen“ zu entheben, „insbesondere, wenn sie ihren Obliegenheiten nicht oder nicht rechtzeitig nachkommen“, von Amts wegen oder auf Antrag der Gläubigerversammlung.
* **§ 88 Abs 4:** Fällt ein Mitglied weg, „so hat das Gericht eine andere Person“ zu bestellen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 88 1/8; VwGH: § 88 0/3 (nicht ausgewertet); VfGH: § 88 2/0. Alle Rechtssätze der Justiz sind gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. 8 Ob 60/18h, 8 Ob 97/10p und 8 Ob 281/01h sind im Volltext gelesen.

* **OGH 8 Ob 281/01h, RS0116022** (zur KO, 2002, zuletzt 2024): Zahl und Mitglieder bestimmt das Gericht »nach freiem Ermessen«. Einzelne Gläubiger haben nur ein Vorschlagsrecht; das Gericht ist daran »in keiner Weise gebunden«, und ein Rekursrecht gibt es nicht. Eine Erweiterung ist bis sieben Mitglieder zulässig, wenn sie tunlich ist.
* **OGH 8 Ob 97/10p, RS0126390** (zur KO, 2010, zuletzt 2024): Die Enthebung eines Mitglieds kann nur die Gläubigerversammlung beantragen; alle anderen, auch der Schuldner, »können eine solche Maßnahme nur anregen«.
* **OGH 8 Ob 60/18h, RS0132102** (2018): Auch die Enthebung eines Mitglieds muss »zwingend« öffentlich bekannt gemacht werden.
* **VfGH G 46/2022 ua:** Der Antrag eines Beteiligten, unter anderem § 88 IO aufzuheben, ist im Insolvenzverfahren unzulässig.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP: Der Ausschuss ist beim Verkauf des Unternehmens seit 2002 immer nötig, weil es Fälle gab, in denen Unternehmen planmäßig schuldenfrei an die eigene Familie übertragen wurden.

## Befunde

* **Ohne Gläubigerausschuss kein Unternehmensverkauf** (`io_ausschuss_noetig`): Dann muss das Gericht einen bestellen, auch bei einem kleinen Betrieb.
* **Auch wer gar nicht Gläubiger ist, kann Mitglied sein** (`io_ausschuss_mitglied`).
* **Ein Gläubiger kann einen Sitz vorschlagen, aber nicht verlangen** (`io_ausschuss_antrag`).

## Auslegung

* **Beim Verkauf einer einzelnen Liegenschaft** (§ 117 Abs 1 Z 3) gilt Satz 2 nicht; es bleibt bei Satz 1. Ob das Gericht anstelle eines fehlenden Ausschusses genehmigt, regelt § 88 nicht.
* **Kein Unternehmen:** Satz 1 stellt auf das Unternehmen ab; ohne eines sagt § 88 nichts über einen Ausschuss.
* **Mitglied für die Arbeitnehmer:** „hievon eines“ ist als mindestens eines gelesen; ein zweites Mitglied, das aus dem Kreis der Arbeitnehmer kommt, schadet nicht.
* **Weniger als drei Mitglieder nach einem Wegfall:** Das Gericht hat nachzubesetzen. Ob der Ausschuss bis dahin beschließen kann, ist § 89 und hier nicht gerechnet.

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Aufgaben und Beschlüsse des Ausschusses (§ 89), Genehmigungen (§ 117), Haftung und Auslagen der Mitglieder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 88 IO (Gläubigerausschuss: Bestellung, Mitglieder, Enthebung), OGH 8 Ob 281/01h, 8 Ob 97/10p, 8 Ob 60/18h | `io_ausschuss_noetig`, `io_ausschuss_zusammensetzung`, `io_ausschuss_mitglied`, `io_ausschuss_antrag`, `io_ausschuss_enthebung`, `io_ausschuss_bekanntmachung`

namespace AustrianLawLean.IO.Glaeubigerausschuss

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wann es einen Ausschuss braucht (§ 88 Abs 1) -/

/-- Was der Verwalter verkaufen oder verpachten will (§ 117 Abs 1). -/
inductive Vorhaben where
  /-- Kein solches Geschäft. -/
  | keines
  /-- Z 1: das Unternehmen oder den Anteil an einem Unternehmen. -/
  | unternehmen
  /-- Z 2: das gesamte bewegliche Anlage- und Umlaufvermögen oder einen für den Betrieb notwendigen Teil. -/
  | gesamtesVermoegen
  /-- Z 3: eine Liegenschaft. -/
  | liegenschaft
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 1 und 2: Hat das Gericht einen Gläubigerausschuss beizuordnen? `geboten`: Eigenart oder besonderer Umfang des Unternehmens lassen ihn geboten erscheinen; `nein` auch, wenn es kein Unternehmen gibt.
    * @key p88/abs1/satz1
    * @key p88/abs1/satz2 -/
def beizuordnen (geboten : Wertung) : Vorhaben → Ausgang
  | .unternehmen | .gesamtesVermoegen => .besteht
  | .keines | .liegenschaft => folgeWenn geboten

/-- Beim Verkauf des Unternehmens immer, sonst nur, wenn es Eigenart oder Umfang verlangen. -/
theorem io_ausschuss_noetig :
    beizuordnen .nein .unternehmen = .besteht ∧ beizuordnen .nein .gesamtesVermoegen = .besteht ∧ beizuordnen .nein .liegenschaft = .nichtGeregelt ∧ beizuordnen .nein .keines = .nichtGeregelt ∧ beizuordnen .ja .keines = .besteht ∧ beizuordnen .offen .liegenschaft = .offen := by
  decide

/-! ## Mitglieder (§ 88 Abs 1 und 2) -/

/-- Wer Mitglied werden soll. -/
inductive Kandidat where
  /-- Ein Gläubiger. -/
  | glaeubiger
  /-- Jemand für die Belange der Arbeitnehmer. -/
  | fuerArbeitnehmer
  /-- Ein Mensch oder eine juristische Person, die nicht Gläubiger ist. -/
  | nichtGlaeubiger
  /-- Dienststelle einer Gebietskörperschaft, etwa des Bundes. -/
  | dienststelle
  /-- Jemand oder etwas ohne Rechtspersönlichkeit, etwa ein Arbeitskreis. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 88 Abs 2 Satz 1: Kann das Gericht diese Person bestellen? Der letzte Fall steht nicht im Gesetz.
    * @key p88/abs2/satz1
    * @nicht-modelliert p88/abs2/satz2: Vertretung auf eigene Gefahr und Kosten. -/
def bestellbar : Kandidat → Ausgang
  | .glaeubiger | .fuerArbeitnehmer | .nichtGlaeubiger | .dienststelle => .besteht
  | .sonstiger => .nichtGeregelt

/-- Mitglied muss kein Gläubiger sein. -/
theorem io_ausschuss_mitglied :
    bestellbar .glaeubiger = .besteht ∧ bestellbar .fuerArbeitnehmer = .besteht ∧ bestellbar .nichtGlaeubiger = .besteht ∧ bestellbar .dienststelle = .besteht ∧ bestellbar .sonstiger = .nichtGeregelt := by
  decide

/-- § 88 Abs 1 Satz 1: Ist der Ausschuss richtig zusammengesetzt? Drei bis sieben Mitglieder, eines für die Arbeitnehmer.
    * @key p88/abs1/satz1 -/
def zusammensetzungRichtig (mitglieder : List Kandidat) : Bool :=
  decide (3 ≤ mitglieder.length ∧ mitglieder.length ≤ 7) && mitglieder.contains .fuerArbeitnehmer && mitglieder.all (fun k => bestellbar k = .besteht)

/-- Drei und sieben Mitglieder gehen, zwei und acht nicht; ohne Mitglied für die Arbeitnehmer auch nicht. -/
theorem io_ausschuss_zusammensetzung :
    zusammensetzungRichtig [.fuerArbeitnehmer, .glaeubiger, .nichtGlaeubiger] = true ∧ zusammensetzungRichtig [.fuerArbeitnehmer, .glaeubiger] = false ∧ zusammensetzungRichtig (.fuerArbeitnehmer :: List.replicate 6 .glaeubiger) = true ∧ zusammensetzungRichtig (.fuerArbeitnehmer :: List.replicate 7 .glaeubiger) = false ∧ zusammensetzungRichtig [.glaeubiger, .glaeubiger, .glaeubiger] = false ∧ zusammensetzungRichtig [.fuerArbeitnehmer, .glaeubiger, .sonstiger] = false := by
  decide

/-! ## Anträge, Enthebung, Nachbesetzung (§ 88 Abs 1, 3 und 4) -/

/-- Wer etwas verlangt. -/
inductive Person where
  /-- Die Gläubigerversammlung. `erste`: Es ist die erste. `dafuerEinberufen`: Sie wurde mit diesem Gegenstand einberufen. -/
  | glaeubigerversammlung (erste dafuerEinberufen : Bool)
  /-- Ein einzelner Gläubiger. -/
  | glaeubiger
  /-- Der Schuldner. -/
  | schuldner
  deriving DecidableEq, Repr

/-- Was die Person erreichen kann. -/
inductive Einfluss where
  /-- Sie hat ein Antragsrecht; das Gericht muss über den Antrag entscheiden. -/
  | antrag
  /-- Sie kann es nur anregen oder jemanden vorschlagen; ein Rekurs steht ihr nicht zu. -/
  | anregung
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 1 und Abs 3 mit 8 Ob 281/01h, 8 Ob 97/10p: Kann diese Person einen Ausschuss oder die Enthebung eines Mitglieds beantragen?
    * @key p88/abs1/satz1
    * @key p88/abs1/satz3
    * @key p88/abs3
    * @nicht-modelliert p88/abs1/satz4: Vernehmung der Belegschaft und der gesetzlichen Interessenvertretungen. -/
def einfluss : Person → Einfluss
  | .glaeubigerversammlung erste dafuerEinberufen => if erste || dafuerEinberufen then .antrag else .anregung
  | .glaeubiger | .schuldner => .anregung

/-- Nur die Gläubigerversammlung stellt Anträge, die spätere nur, wenn der Punkt angekündigt war. -/
theorem io_ausschuss_antrag :
    einfluss (.glaeubigerversammlung true false) = .antrag ∧ einfluss (.glaeubigerversammlung false true) = .antrag ∧ einfluss (.glaeubigerversammlung false false) = .anregung ∧ einfluss .glaeubiger = .anregung ∧ einfluss .schuldner = .anregung := by
  decide

/-- § 88 Abs 3: Hat das Gericht das Mitglied zu entheben, auch ohne Antrag? `pflichtenVersaeumt`: Es kommt seinen Obliegenheiten nicht oder nicht rechtzeitig nach. `andererWichtigerGrund`: ein anderer wichtiger Grund.
    * @key p88/abs3 -/
def entheben (pflichtenVersaeumt andererWichtigerGrund : Wertung) : Ausgang := folgeWenn (pflichtenVersaeumt.oder andererWichtigerGrund)

/-- § 88 Abs 4: Hat das Gericht jemand anderen zu bestellen? `abgelehnt`, `enthoben`, `sonstWeggefallen`: ein Grund genügt.
    * @key p88/abs4 -/
def nachbesetzen (abgelehnt enthoben sonstWeggefallen : Bool) : Ausgang := if abgelehnt || enthoben || sonstWeggefallen then .besteht else .nichtGeregelt

/-- Enthebung bei Säumnis oder anderem wichtigen Grund; Nachfolge bei jedem Wegfall. -/
theorem io_ausschuss_enthebung :
    entheben .ja .nein = .besteht ∧ entheben .nein .ja = .besteht ∧ entheben .nein .nein = .nichtGeregelt ∧ entheben .offen .nein = .offen ∧ nachbesetzen true false false = .besteht ∧ nachbesetzen false true false = .besteht ∧ nachbesetzen false false true = .besteht ∧ nachbesetzen false false false = .nichtGeregelt := by
  decide

/-- Ein Vorgang um den Ausschuss. -/
inductive Vorgang where
  /-- Der Ausschuss wird beigeordnet oder erweitert. -/
  | bestellung
  /-- Ein Mitglied wird enthoben (RS0132102). -/
  | enthebung
  /-- Jemand regt eine Änderung an. -/
  | anregung
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 5: Ist das öffentlich bekannt zu machen?
    * @key p88/abs1/satz5 -/
def bekanntmachen : Vorgang → Ausgang
  | .bestellung | .enthebung => .besteht
  | .anregung => .nichtGeregelt

/-- Bestellung und Enthebung. -/
theorem io_ausschuss_bekanntmachung : bekanntmachen .bestellung = .besteht ∧ bekanntmachen .enthebung = .besteht ∧ bekanntmachen .anregung = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.Glaeubigerausschuss
