import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Sind Gewässer öffentlich oder privat? (§§ 1 bis 3 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 1
(`NOR12141144`), § 2 (`NOR12141084`), § 3 (`NOR12141145`). Das Modell rechnet mit dem geltenden Text; frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 1 WRG:**
  * § 1: „Die Gewässer sind entweder öffentliche oder private; jene bilden einen Teil des öffentlichen Gutes (§ 287 ABGB.).“
* **§ 2 WRG:**
  * § 2 Abs 1 Satz 1: „Öffentliche Gewässer sind:“
  * § 2 Abs 1 lit a: „die im Anhang A zu diesem Bundesgesetze namentlich aufgezählten Ströme, Flüsse, Bäche und Seen mit allen ihren Armen, Seitenkanälen und Verzweigungen;“
  * § 2 Abs 1 lit b: „Gewässer, die schon vor Inkrafttreten dieses Bundesgesetzes anläßlich der Erteilung einer wasserrechtlichen Bewilligung als öffentliche behandelt wurden, von der betreffenden Stelle angefangen;“
  * § 2 Abs 1 lit c: „alle übrigen Gewässer, sofern sie nicht in diesem Bundesgesetze ausdrücklich als Privatgewässer bezeichnet werden.“
  * § 2 Abs 2 Satz 1: „Insoweit für die im Abs. 1 genannten Gewässer ein besonderer vor dem Jahre 1870 entstandener Privatrechtstitel nachgewiesen wird, sind diese Gewässer als Privatgewässer anzusehen.“
  * § 2 Abs 2 Satz 2: „Das Eigentum an den Ufergrundstücken oder dem Bette des Gewässers bildet keinen solchen Privatrechtstitel.“
  * § 2 Abs 3: „Durch die zu anderen als Verbrauchszwecken vorgenommene Ableitung aus einem öffentlichen Gewässer verliert der abgeleitete Teil seine Eigenschaft als öffentliches Gewässer nicht.“
  * § 2 Abs 4: „Öffentliche Gewässer behalten diese rechtliche Eigenschaft auch in ihren unterirdischen Strecken sowie auch dann, wenn ihr Bett nicht ständig Wasser enthält.“
* **§ 3 WRG:**
  * § 3 Abs 1 Satz 1: „Außer den im § 2 Abs. 2 bezeichneten Gewässern sind folgende Gewässer Privatgewässer und gehören, wenn nicht von anderen erworbene Rechte vorliegen, dem Grundeigentümer:“
  * § 3 Abs 1 lit a: „das in einem Grundstück enthaltene unterirdische Wasser (Grundwasser) und das aus einem Grundstücke zutage quellende Wasser;“
  * § 3 Abs 1 lit b: „die sich auf einem Grundstück aus atmosphärischen Niederschlägen sammelnden Wässer;“
  * § 3 Abs 1 lit c: „das in Brunnen, Zisternen, Teichen oder anderen Behältern enthaltene und das in Kanälen, Röhren usw. für Verbrauchszwecke abgeleitete Wasser; ferner, soweit nicht die Bestimmungen des § 2 Abs. 1 lit. a und b entgegenstehen,“
  * § 3 Abs 1 lit d: „Seen, die nicht von einem öffentlichen Gewässer gespeist oder durchflossen werden;“
  * § 3 Abs 1 lit e: „die Abflüsse aus den vorgenannten Gewässern bis zu ihrer Vereinigung mit einem öffentlichen Gewässer.“
  * § 3 Abs 2: „Für die dem Salzmonopol unterliegenden Salzquellen, für die zum Bergregal gehörenden Zementwässer und für die Grubenwässer gelten die bezüglichen besonderen gesetzlichen Bestimmungen.“
  * § 3 Abs 3: „Die im Abs. 1 lit. d und e genannten Privatgewässer sind, insofern nichts anderes nachgewiesen wird, als Zugehör der Grundstücke zu betrachten, auf oder zwischen denen sie sich befinden und zwar nach Maßgabe der Uferlänge eines jeden Grundstückes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz, `WRG §1` (2 Treffer, beide gelesen), `WRG §2` (18 Treffer, zehn gelesen), `WRG §3` (14 Treffer, zehn gelesen). VwGH `WRG 1959 §2` (34 Treffer, die ersten zehn geholt).

* **§ 2 Abs 2, OGH RS0082049** (`ECLI:AT:OGH0002:1978:RS0082049`): »Da Gewässer im Zweifel öffentliche Gewässer sind und ein Privatrechtstitel nachgewiesen werden muß, obliegt die Beweislast des Bestehens eines solchen Titels demjenigen, der ihn behauptet.« Das Modell liest daraus: Ist der Titel nicht erwiesen, bleibt das Gewässer öffentlich (`titelTraegt`, Eingabe ‚nicht erwiesen‘).
* **§ 2 Abs 2, OGH RS0082069** (`ECLI:AT:OGH0002:1978:RS0082069`): »Als Entstehungsart eines Privatrechtstitels kommen vor allem Privilegien, Schenkungen und Käufe (vom Staate), vor dem ABGB auch Ersitzung und Usurpation in Betracht. Auch Kaufverträge, Privilegien und Verleihbriefe bedürfen allerdings grundsätzlich einer näheren Prüfung, ob dem Vorbesitzer wirklich Eigentum zustand. Anzuwenden ist jedenfalls das seinerzeit geltende Recht.« Zur Art des Titels; das Modell führt die Prüfung als Eingabe.
* **§ 2 Abs 2, OGH RS0082077** (`ECLI:AT:OGH0002:1978:RS0082077`): »Zum Nachweis eines Privatrechtstitels genügt nicht der bloße Beweis der Ausübung bestimmter Wasserbenützungsrechte, die auch am öffentlichen Gut bestehen oder erworben werden können. Insbesondere darf aus dem Bestehen des Fischereirechtes an einem Gewässer kein Schluß auf das Eigentum an diesem gezogen werden. Auch der Grundsteuerkataster beweist weder das Eigentum noch den Besitz; so beweist das Parzellenprotokoll nur, daß die Parzellen mit dem übrigen Grundbesitz der einzelnen Insassen versteuert wurden.« Bloße Benutzungs- und Fischereirechte sind kein Titel (`Titel.nurBenutzungOderFischerei`).
* **§ 2 Abs 1 lit a, OGH RS0119344** (`ECLI:AT:OGH0002:2004:RS0119344`): »Zum Begriff "Seitenkanäle" in § 2 Abs 1 lit a WRG 1959. Unter "Kanal" ist im Gegensatz zu den Begriffen "Arme" und "Verzweigungen" - entsprechend dem offenkundig am allgemeinen Sprachgebrauch orientierten Verständnis des Gesetzgebers - ein durch Menschenhand geschaffenes Gerinne zu verstehen.« Zum Seitenkanal; welche Anlage ein solcher ist, bleibt Eingabe (`imAnhangA`).
* **§ 3 Abs 1 lit a, OGH RS0082092** (`ECLI:AT:OGH0002:1979:RS0082092`): »Das in einem Grundstück enthaltene unterirdische Wasser, das sogenannte Grundwasser, ist ein Privatgewässer, das nach ausdrücklicher Anordnung des Gesetzes dem Grundeigentümer gehört, wenn nicht von anderen erworbene Rechte vorliegen. Die Benützung des Grundwassers durch den Eigentümer unterliegt freilich gesetzlichen Beschränkungen.« Grundwasser ist Privatgewässer (`Art.grundwasserOderQuelle`).
* **§ 3 Abs 1 lit d, OGH RS0119338** (`ECLI:AT:OGH0002:2004:RS0119338`): »Ist ein See ein Privatgewässer im Sinne des § 3 Abs 1 lit d WRG, dann richtet sich, sofern nicht von anderen erworbene Rechte vorliegen, der Grenzverlauf zu anrainenden Grundstücken (Ufergrundstücken) nach den Grundstückseigentumsgrenzen, weil Privatgewässer als Zugehör der jeweiligen Grundstücke zu betrachten sind. Der regelmäßig wiederkehrende ordentliche Höchstwasserstand ist hier nicht maßgeblich.« Zur Grenze eines privaten Sees; die Grenzziehung ist nicht modelliert.
* **§ 3 Abs 1 lit e, VwGH 2005/07/0170** (22. 2. 2007, `ECLI:AT:VWGH:2007:2005070170.X01`): »Das Vorliegen eines Privatgewässers nach § 3 Abs 1 lit e WRG 1959 kann nur dann bejaht werden, wenn § 2 Abs 1 lit a und b WRG 1959 dem nicht entgegen stehen.« Das stützt die Lesart des Modells zum Vorbehalt (`statusOhneTitel`).
* **§ 3 Abs 1 lit d, VwGH Ro 2021/03/0009** (24. 5. 2022, `ECLI:AT:VWGH:2022:RO2021030009.J02`): »Ein stehendes Gewässer wird nicht allein deswegen zu einem fließenden Gewässer, weil es einen Zufluss und Abfluss besitzt, weisen doch die meisten Teiche und Seen einen Zufluss und Abfluss auf, ohne dass sie dadurch die Eigenschaft als stehendes Gewässer verlieren« Zum stehenden Gewässer; die Abgrenzung ist Eingabe (`Art`).

## Annahmen

* **„ferner, soweit nicht die Bestimmungen des § 2 Abs. 1 lit. a und b entgegenstehen“ (§ 3 Abs 1):** Der Satzteil steht am Ende der lit c, nach dem Strichpunkt und vor lit d und e. Das Modell bezieht ihn auf lit d (Seen) und lit e (Abflüsse), nicht auf lit a bis c. So folgt: Ein See, der nach lit a oder b öffentlich ist, ist kein Privatgewässer nach lit d; ein Teich, Brunnen oder Grundwasser bleibt privat (`vorbehalt_nur_bei_see_und_abfluss`). Für lit e sagt das VwGH 2005/07/0170 (siehe Rechtsprechung); zu lit d wurde unter den gelesenen Treffern nichts gefunden (VwGH `WRG 1959 §2` und OGH `WRG §3`, je die ersten zehn Treffer).
* Ein Merkmal, das nicht geklärt ist, ist `offen`; ein Nein folgt nie aus dem Schweigen.
* § 3 Abs 2: Für Salzquellen, Zement- und Grubenwässer gelten die besonderen Gesetze; das Modell gibt dort auch mit Privatrechtstitel ‚Sondergesetz‘ aus.
* § 3 Abs 1 Satz 1 ordnet die Gewässer der lit a bis e dem Grundeigentümer zu, ‚außer den im § 2 Abs. 2 bezeichneten‘; für die durch Titel privat gewordenen und die Sondergesetz-Gewässer sagt er nichts (`nichtNachAbs1`).
* „von der betreffenden Stelle angefangen“ (§ 2 Abs 1 lit b): Die Eingabe `alsOeffentlichBehandelt` gilt für die Stelle, um die es geht.

## Befunde

* **Befund in Alltagssprache (`sonstiges_gewaesser_ohne_titel_oeffentlich`):** Ein Bach gehört nicht schon deshalb Ihnen, weil Ihnen beide Ufer gehören; ohne alten Titel ist er öffentlich.
* **Befund in Alltagssprache (`wrg_gehoert_beispiele`):** Dass Privatgewässer dem Grundeigentümer gehören, sagt das Gesetz nur für Grundwasser, Regenwasser, Teich, Brunnen und bestimmte Seen und Abflüsse.
* **Gewässer außerhalb des § 3 ohne Privatrechtstitel sind öffentlich (`sonstiges_gewaesser_ohne_titel_oeffentlich`):** Wer nicht zu den Fällen des § 3 gehört, ist öffentlich, ob er in Anhang A steht oder nicht (§ 2 Abs 1 lit c).
* **Ufer oder Bett zu besitzen reicht nicht (`ufereigentum_wie_kein_titel`):** Der besondere Privatrechtstitel muss vor 1870 entstanden sein; das Eigentum am Ufer oder am Bett ist keiner.
* **Ableitung zu Verbrauchszwecken (`ableitung_verbrauch_privat`):** Wird Wasser aus einem öffentlichen Gewässer für Verbrauchszwecke abgeleitet, ist der abgeleitete Teil privat (§ 3 Abs 1 lit c); ist der Zweck ein anderer, bleibt er öffentlich (§ 2 Abs 3).

## Nicht modelliert

* Die Liste des Anhangs A (die Eingabe `imAnhangA` sagt, ob das Gewässer dort steht), die besonderen Gesetze für Salzquellen, Zement- und Grubenwässer (§ 3 Abs 2), § 287 ABGB.
* @nicht-modelliert p1/t1: Einteilung in öffentliche und private Gewässer ohne eigene Rechtsfolge; die Zuordnung steht in `status`
* @nicht-modelliert p3/abs2: Verweis auf die besonderen Gesetze; das Modell gibt dort ‚Sondergesetz‘ aus, ohne deren Inhalt zu rechnen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 WRG: öffentliche und private Gewässer, Privatrechtstitel, Zugehör nach Uferlänge, OGH RS0082049 | `sonstiges_gewaesser_ohne_titel_oeffentlich`, `ufereigentum_wie_kein_titel`, `vorbehalt_nur_bei_see_und_abfluss`

namespace AustrianLawLean.WRG.Gewaesser1

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gewässerart, soweit §§ 2 und 3 sie unterscheiden. -/
inductive Art where
  /-- Fluss, Bach oder sonstiges Gewässer, das § 3 nicht ausdrücklich als privat nennt. -/
  | sonstiges
  /-- Grundwasser oder aus einem Grundstück zutage quellendes Wasser (§ 3 Abs 1 lit a). -/
  | grundwasserOderQuelle
  /-- Niederschlagswasser, das sich auf einem Grundstück sammelt (lit b). -/
  | niederschlag
  /-- Brunnen, Zisterne, Teich oder anderer Behälter (lit c). -/
  | behaelter
  /-- In Kanälen, Röhren usw. abgeleitetes Wasser: aus einem öffentlichen Gewässer (`ausOeffentlichem`) und für Verbrauchszwecke (`verbrauch`). -/
  | ableitung (ausOeffentlichem verbrauch : Wertung)
  /-- See: wird er von einem öffentlichen Gewässer gespeist oder durchflossen (§ 3 Abs 1 lit d)? -/
  | see (gespeistOderDurchflossen : Wertung)
  /-- Abfluss aus einem der genannten Privatgewässer bis zur Vereinigung mit einem öffentlichen Gewässer (lit e). -/
  | abflussAusPrivatem
  /-- Salzquellen des Salzmonopols, Zementwässer des Bergregals, Grubenwässer (§ 3 Abs 2). -/
  | sondergesetz

/-- Was über einen Privatrechtstitel bekannt ist (§ 2 Abs 2). -/
inductive Titel where
  /-- Ein besonderer Privatrechtstitel aus der Zeit vor 1870 ist nachgewiesen. -/
  | besondererVor1870
  /-- Ein Titel, der erst 1870 oder später entstand. -/
  | ab1870
  /-- Nur Eigentum an den Ufergrundstücken oder am Bett. -/
  | nurUferOderBett
  /-- Nur die Ausübung von Benutzungs- oder Fischereirechten (OGH RS0082077). -/
  | nurBenutzungOderFischerei
  /-- Kein Titel erwiesen. -/
  | nichtErwiesen
  /-- Noch nicht beurteilt. -/
  | nichtBeurteilt
  deriving DecidableEq, Repr

/-- Die Einordnung des Gewässers. -/
inductive Status where
  /-- Öffentliches Gewässer (§ 2). -/
  | oeffentlich
  /-- Privatgewässer (§ 2 Abs 2 oder § 3). -/
  | privat
  /-- Es gelten die besonderen Gesetze des § 3 Abs 2. -/
  | sondergesetz
  /-- Nach den Angaben nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 Abs 2 WRG: Trägt das, was über den Titel bekannt ist, die Einordnung als Privatgewässer?
    @key p2/abs2/satz1
    @key p2/abs2/satz2 -/
def titelTraegt : Titel → Wertung
  | .besondererVor1870 => .ja
  | .ab1870 => .nein
  | .nurUferOderBett => .nein
  | .nurBenutzungOderFischerei => .nein
  | .nichtErwiesen => .nein
  | .nichtBeurteilt => .offen

/-- Öffentlich nach § 2 Abs 1 lit a oder lit b: im Anhang A genannt oder vor Inkrafttreten bei einer Bewilligung als öffentlich behandelt.
    @key p2/abs1/lita
    @key p2/abs1/litb -/
def nachLitAOderB (imAnhangA alsOeffentlichBehandelt : Wertung) : Wertung := imAnhangA.oder alsOeffentlichBehandelt

/-- §§ 2 und 3 WRG ohne einen Privatrechtstitel: die Art des Gewässers entscheidet. lit a bis c (Grundwasser, Niederschlag, Behälter, Ableitung für
    Verbrauchszwecke) sind privat; lit d und e nur, soweit § 2 Abs 1 lit a und b nicht entgegenstehen; alles übrige ist öffentlich (§ 2 Abs 1 lit c);
    die Ableitung aus einem öffentlichen Gewässer zu anderen als Verbrauchszwecken behält die Eigenschaft (§ 2 Abs 3).
    @key p2/abs1/satz1
    @key p2/abs1/litc
    @key p2/abs3
    @key p2/abs4
    @key p3/abs1/satz1
    @key p3/abs1/lita
    @key p3/abs1/litb
    @key p3/abs1/litc
    @key p3/abs1/litd
    @key p3/abs1/lite -/
def statusOhneTitel (art : Art) (imAnhangA alsOeffentlichBehandelt : Wertung) : Status :=
  match art with
  | .sondergesetz => .sondergesetz
  | .grundwasserOderQuelle => .privat
  | .niederschlag => .privat
  | .behaelter => .privat
  | .ableitung aus verbrauch =>
      match verbrauch, aus with
      | .ja, _ => .privat
      | .nein, .ja => .oeffentlich
      | _, _ => .offen
  | .see gespeist =>
      match nachLitAOderB imAnhangA alsOeffentlichBehandelt, gespeist with
      | .ja, _ => .oeffentlich
      | _, .ja => .oeffentlich
      | .nein, .nein => .privat
      | _, _ => .offen
  | .abflussAusPrivatem =>
      match nachLitAOderB imAnhangA alsOeffentlichBehandelt with
      | .ja => .oeffentlich
      | .nein => .privat
      | .offen => .offen
  | .sonstiges => .oeffentlich

/-- §§ 2 und 3 WRG: Ist das Gewässer öffentlich oder privat? Ein nachgewiesener Titel macht es privat (§ 2 Abs 2, „Insoweit“: für den Teil, für den der
    Titel gilt); ist der Titel nicht beurteilt, steht nur ein privates Ergebnis fest. Unterirdische und nicht ständig wasserführende Strecken eines
    öffentlichen Gewässers bleiben öffentlich (§ 2 Abs 4): Die Angaben beziehen sich auf das Gewässer als Ganzes. -/
def status (art : Art) (imAnhangA alsOeffentlichBehandelt : Wertung) (titel : Titel) : Status :=
  if statusOhneTitel art imAnhangA alsOeffentlichBehandelt = .sondergesetz then .sondergesetz else
  match titelTraegt titel with
  | .ja => .privat
  | .nein => statusOhneTitel art imAnhangA alsOeffentlichBehandelt
  | .offen =>
      match statusOhneTitel art imAnhangA alsOeffentlichBehandelt with
      | .privat => .privat
      | _ => .offen

/-- § 3 Abs 1 Satz 1 WRG: Wem das Privatgewässer gehört. -/
inductive Gehoert where
  /-- Dem Grundeigentümer. -/
  | grundeigentuemer
  /-- Den Personen, die ein Recht daran erworben haben. -/
  | erworbeneRechte
  /-- § 3 Abs 1 sagt nichts: öffentliches Gewässer, ein durch Titel privat gewordenes (§ 2 Abs 2) oder Sondergesetz (§ 3 Abs 2). -/
  | nichtNachAbs1
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Satz 1 WRG: „wenn nicht von anderen erworbene Rechte vorliegen, dem Grundeigentümer“, und zwar für die Gewässer der lit a bis e; die Eingaben zur Art und zum Titel sind die der `status`-Prüfung.
    @key p3/abs1/satz1 -/
def gehoert (art : Art) (imAnhangA alsOeffentlichBehandelt : Wertung) (titel : Titel) (erworbeneRechteAnderer : Wertung) : Gehoert :=
  match statusOhneTitel art imAnhangA alsOeffentlichBehandelt with
  | .privat =>
      match erworbeneRechteAnderer with
      | .ja => .erworbeneRechte
      | .nein => .grundeigentuemer
      | .offen => .offen
  | .oeffentlich => if titelTraegt titel = .offen then .offen else .nichtNachAbs1
  | .sondergesetz => .nichtNachAbs1
  | .offen => .offen

/-- § 3 Abs 3 WRG: Die Aufteilung eines privaten Sees oder Abflusses (lit d, e) nach der Uferlänge. `flaeche` in einer ganzzahligen Einheit; der Anteil
    wird abgerundet. `none`, wenn etwas anderes nachgewiesen ist, die Uferlänge des Gewässers 0 ist oder die eigene Länge größer als die gesamte.
    @key p3/abs3 -/
def anteilNachUferlaenge (anderesNachgewiesen : Bool) (flaeche eigeneUferlaenge gesamtUferlaenge : Nat) : Option Nat :=
  if anderesNachgewiesen then none
  else if gesamtUferlaenge = 0 then none
  else if eigeneUferlaenge ≤ gesamtUferlaenge then some (flaeche * eigeneUferlaenge / gesamtUferlaenge)
  else none

/-- Gewässer außerhalb des § 3 sind ohne Titel öffentlich, gleich ob Anhang A sie nennt (§ 2 Abs 1 lit c). Abflüsse aus Privatgewässern (lit e) fallen nicht darunter. -/
theorem sonstiges_gewaesser_ohne_titel_oeffentlich (a b : Wertung) : status .sonstiges a b .nichtErwiesen = .oeffentlich := by
  cases a <;> cases b <;> rfl

/-- § 2 Abs 2 Satz 2: Das Eigentum an Ufer oder Bett wirkt wie kein Titel. -/
theorem ufereigentum_wie_kein_titel (art : Art) (a b : Wertung) : status art a b .nurUferOderBett = status art a b .nichtErwiesen := rfl

/-- Ein vor 1870 entstandener, nachgewiesener Titel macht jedes Gewässer privat, für das nicht die Sondergesetze gelten. -/
theorem titel_vor_1870_privat (art : Art) (a b : Wertung) (h : statusOhneTitel art a b ≠ .sondergesetz) : status art a b .besondererVor1870 = .privat := by
  unfold status
  rw [ite_eq_right h]
  rfl

/-- Der Vorbehalt des § 2 Abs 1 lit a und b wirkt nur bei See und Abfluss: Teich, Brunnen und Grundwasser bleiben privat, ein öffentlich genannter See
    ist öffentlich, auch wenn er nicht gespeist wird. -/
theorem vorbehalt_nur_bei_see_und_abfluss :
    status .behaelter .ja .ja .nichtErwiesen = .privat ∧ status .grundwasserOderQuelle .ja .nein .nichtErwiesen = .privat ∧
    status (.see .nein) .ja .nein .nichtErwiesen = .oeffentlich ∧ status (.see .nein) .nein .nein .nichtErwiesen = .privat ∧
    status (.see .ja) .nein .nein .nichtErwiesen = .oeffentlich ∧ status (.see .nein) .offen .nein .nichtErwiesen = .offen ∧
    status .abflussAusPrivatem .nein .ja .nichtErwiesen = .oeffentlich ∧ status .abflussAusPrivatem .nein .nein .nichtErwiesen = .privat ∧
    status .abflussAusPrivatem .offen .nein .nichtErwiesen = .offen := by
  decide

/-- § 2 Abs 3 gegen § 3 Abs 1 lit c: Ableitung für Verbrauch ist privat, andere Ableitung aus öffentlichem Wasser bleibt öffentlich; unklar bleibt offen. -/
theorem ableitung_verbrauch_privat (a b : Wertung) :
    status (.ableitung .ja .ja) a b .nichtErwiesen = .privat ∧ status (.ableitung .ja .nein) a b .nichtErwiesen = .oeffentlich ∧
    status (.ableitung .nein .nein) a b .nichtErwiesen = .offen ∧ status (.ableitung .ja .offen) a b .nichtErwiesen = .offen := by
  cases a <;> cases b <;> decide

/-- Ein nicht beurteilter Titel lässt nur das private Ergebnis stehen. -/
theorem titel_nicht_beurteilt_beispiel :
    status .sonstiges .nein .nein .nichtBeurteilt = .offen ∧ status .behaelter .nein .nein .nichtBeurteilt = .privat ∧
    status .sondergesetz .nein .nein .nichtBeurteilt = .sondergesetz ∧ status .sondergesetz .nein .nein .nichtErwiesen = .sondergesetz ∧
    status .sondergesetz .nein .nein .besondererVor1870 = .sondergesetz := by
  decide

/-- Benutzungs- und Fischereirechte, Titel ab 1870 und bloße Nichtnachweise tragen nicht; der nicht beurteilte Titel ist offen. -/
theorem wrg_titel_beispiele :
    titelTraegt .nurBenutzungOderFischerei = .nein ∧ titelTraegt .ab1870 = .nein ∧ titelTraegt .nichtErwiesen = .nein ∧
    titelTraegt .besondererVor1870 = .ja ∧ titelTraegt .nichtBeurteilt = .offen := by
  decide

/-- Wem das Privatgewässer gehört: Teich dem Grundeigentümer oder den Berechtigten; Titelgewässer, öffentliche und Sondergesetz-Gewässer regelt Abs 1 nicht. -/
theorem wrg_gehoert_beispiele :
    gehoert .behaelter .nein .nein .nichtErwiesen .nein = .grundeigentuemer ∧ gehoert .behaelter .nein .nein .nichtErwiesen .ja = .erworbeneRechte ∧
    gehoert .behaelter .nein .nein .nichtErwiesen .offen = .offen ∧ gehoert .sonstiges .nein .nein .besondererVor1870 .nein = .nichtNachAbs1 ∧
    gehoert .sonstiges .nein .nein .nichtErwiesen .nein = .nichtNachAbs1 ∧ gehoert .sonstiges .nein .nein .nichtBeurteilt .nein = .offen ∧
    gehoert .sondergesetz .nein .nein .nichtErwiesen .nein = .nichtNachAbs1 ∧ gehoert (.see .nein) .offen .nein .nichtErwiesen .nein = .offen := by
  decide

/-- Uferanteile: 30 von 100 Metern an einer Fläche von 1 000 Einheiten ergeben 300; das Ganze beim alleinigen Ufer; kein Anteil bei Gegenbeweis,
    Uferlänge 0 oder zu großer eigener Länge. -/
theorem uferanteil_beispiele :
    anteilNachUferlaenge false 1000 30 100 = some 300 ∧ anteilNachUferlaenge false 1000 100 100 = some 1000 ∧
    anteilNachUferlaenge false 1000 101 100 = none ∧ anteilNachUferlaenge false 1000 0 0 = none ∧ anteilNachUferlaenge true 1000 30 100 = none ∧
    anteilNachUferlaenge false 10 1 3 = some 3 := by
  decide

/-- Zwei Anteile, deren Uferlängen die Gesamtlänge nicht übersteigen, sind zusammen nie mehr als die Fläche. -/
theorem uferanteile_nie_ueber_flaeche (f a b g x y : Nat) (hab : a + b ≤ g)
    (hx : anteilNachUferlaenge false f a g = some x) (hy : anteilNachUferlaenge false f b g = some y) : x + y ≤ f := by
  have ha : a ≤ g := by omega
  have hb : b ≤ g := by omega
  by_cases hg : g = 0
  · simp [anteilNachUferlaenge, hg] at hx
  · simp [anteilNachUferlaenge, hg, ha] at hx
    simp [anteilNachUferlaenge, hg, hb] at hy
    subst hx
    subst hy
    have hpos : 0 < g := by omega
    have h1 : f * a / g + f * b / g ≤ (f * a + f * b) / g := by
      rw [Nat.le_div_iff_mul_le hpos, Nat.add_mul]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)
    have h2 : (f * a + f * b) / g ≤ f := by
      rw [← Nat.mul_add]
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm g f]; exact Nat.mul_le_mul_left f hab)
    omega

/-- § 3 Abs 1 lit b: Niederschlagswasser ist ohne Titel Privatgewässer. -/
theorem niederschlag_privat : statusOhneTitel .niederschlag .nein .nein = .privat := rfl

end AustrianLawLean.WRG.Gewaesser1
