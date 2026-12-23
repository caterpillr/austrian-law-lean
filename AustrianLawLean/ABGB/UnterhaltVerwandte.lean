import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Unterhalt unter Verwandten: Großeltern, Erben, Kinder gegenüber Eltern, Kosten der Entbindung (§§ 232 bis 235 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Fünftes Hauptstück „Kindesunterhalt“: § 232 (`NOR40146846`), § 233 (`NOR40172812`), § 234 (`NOR40146848`), § 235 (`NOR40146849`, Überschrift „Ansprüche im Zusammenhang mit der Geburt“). Der Unterhalt der Eltern gegenüber dem Kind (§ 231, Prozentsatzmethode, Eigeneinkünfte) und der Unterhalt zwischen Ehegatten (§ 94) stehen schon in `ABGB.Unterhalt`; die Abstammung vom Vater (§§ 144 bis 148) in `ABGB.VaterschaftAnerkenntnis` und `ABGB.VaterschaftFeststellung`. Die Verjährung im Allgemeinen (§§ 1478 ff) steht in `ABGB.Verjaehrung`.

Zitate:
* **§ 232 ABGB:** „Soweit die Eltern nach ihren Kräften zur Leistung des Unterhalts nicht imstande sind, schulden ihn die Großeltern nach den den Lebensverhältnissen der Eltern angemessenen Bedürfnissen des Kindes. Im Übrigen gilt der § 231 sinngemäß; der Unterhaltsanspruch eines Enkels mindert sich jedoch auch insoweit, als ihm die Heranziehung des Stammes eigenen Vermögens zumutbar ist. Überdies hat ein Großelternteil nur insoweit Unterhalt zu leisten, als er dadurch bei Berücksichtigung seiner sonstigen Sorgepflichten den eigenen angemessenen Unterhalt nicht gefährdet.“
* **§ 233 ABGB:** „Die Schuld eines Elternteils, dem Kind den Unterhalt zu leisten, geht bis zum Wert der Verlassenschaft auf seine Erben über. Auf den Anspruch des Kindes ist alles anzurechnen, was das Kind nach dem Verstorbenen durch eine vertragliche oder letztwillige Zuwendung, als gesetzlichen Erbteil, als Pflichtteil oder durch eine öffentlich-rechtliche oder privatrechtliche Leistung erhält. Reicht der Wert der Verlassenschaft nicht aus, um dem Kind den geschuldeten Unterhalt bis zum voraussichtlichen Eintritt der Selbsterhaltungsfähigkeit zu sichern, so mindert sich der Anspruch des Kindes entsprechend.“
* **§ 234 Abs 1 ABGB:** „Das Kind schuldet seinen Eltern und Großeltern unter Berücksichtigung seiner Lebensverhältnisse den Unterhalt, soweit der Unterhaltsberechtigte nicht imstande ist, sich selbst zu erhalten, und sofern er seine Unterhaltspflicht gegenüber dem Kind nicht gröblich vernachlässigt hat.“
* **§ 234 Abs 2 ABGB:** „Die Unterhaltspflicht der Kinder steht der eines Ehegatten, eines früheren Ehegatten, von Vorfahren und von Nachkommen näheren Grades des Unterhaltsberechtigten im Rang nach. Mehrere Kinder haben den Unterhalt anteilig nach ihren Kräften zu leisten.“
* **§ 234 Abs 3 ABGB:** „Der Unterhaltsanspruch eines Eltern- oder Großelternteils mindert sich insoweit, als ihm die Heranziehung des Stammes eigenen Vermögens zumutbar ist. Überdies hat ein Kind nur insoweit Unterhalt zu leisten, als es dadurch bei Berücksichtigung seiner sonstigen Sorgepflichten den eigenen angemessenen Unterhalt nicht gefährdet.“
* **§ 235 ABGB:** „(1) Der Vater ist verpflichtet, der Mutter die Kosten der Entbindung sowie die Kosten ihres Unterhaltes für die ersten acht Wochen nach der Entbindung und, falls infolge der Entbindung weitere Auslagen notwendig werden, auch diese zu ersetzen. (2) Die Forderung ist mit Ablauf von drei Jahren nach der Entbindung verjährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 232 (21 Treffer, die ersten zehn gelesen), § 233 (126 Treffer, die ersten zehn gelesen), § 234 (1 Treffer), § 235 (kein Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 232, OGH RS0130801** (`ECLI:AT:OGH0002:2016:RS0130801`): »Die Leistungsfähigkeit der Eltern ist im Unterhaltsverfahren eines Enkelkindes gegen die Großeltern als Vorfrage zu prüfen.« Das Modell setzt das um: Der Beitrag der Großeltern hängt vom Betrag ab, den die Eltern nach ihren Kräften leisten können (`grosseltern_nur_subsidiaer`).
* **§ 232, OGH RS0047527** (`ECLI:AT:OGH0002:1951:RS0047527`, Normenkette §§ 231 und 232): »Die Ablegung der Reifeprüfung allein genügt nicht zur Erlangung der Selbsterhaltungsfähigkeit.« Die Selbsterhaltungsfähigkeit ist hier Eingabe (Eigeneinkünfte des Kindes), nicht modelliert.
* **Nicht verwertet:** Die übrigen Treffer zu § 232 und § 233 betreffen die Zählung vor 2013 (Vormund, Kurator, Pflegebefohlene: **RS0081747**, **RS0130542**, **RS0049211**, **RS0049181**, **RS0048220**, **RS0006157**, **RS0049197**, **RS0048161**, **RS0053275**, **RS0006212**, **RS0049030**, **RS0049188**, **RS0081749**, **RS0099285**, **RS0081748**, **RS0008436**). **RS0123501** (`ECLI:AT:OGH0002:2008:RS0123501`) zu § 234: »§ 234 ABGB ist auch auf die Eltern ehelicher Kinder anzuwenden.« betrifft nach der Normenkette (§ 149, AußStrG § 133) die frühere Fassung (Anlegung des Kindesvermögens), nicht den Elternunterhalt, und ist nicht verwertet. Zu § 233 neuer Fassung (Erben) und zu den §§ 234 und 235 fand sich keine Entscheidung.

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Es fand sich keine Entscheidung, die vom Wortlaut abweicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 233 Satz 2 und 3: Satz 2 rechnet auf „den Anspruch des Kindes“ an, was das Kind nach dem Verstorbenen erhält; Satz 1 begrenzt die Schuld der Erben „bis zum Wert der Verlassenschaft“. Ob zuerst angerechnet und dann begrenzt wird oder umgekehrt, sagt der Wortlaut nicht, und das Ergebnis ist verschieden. Das Modell führt beide Lesarten (`Lesart233`) und beweist die Beziehung (`lesarten233_ordnung`, `lesarten233_beispiel`). Ob Zuwendungen aus der Verlassenschaft selbst (Erbteil, Pflichtteil) den Wert der Verlassenschaft bereits mindern, sagt der Wortlaut ebenfalls nicht; der Wert ist Eingabe.
* § 232 Satz 2 sagt „§ 231 sinngemäß“; welche Teile des § 231 (etwa die Prozentsatzmethode, die Betreuung als Beitrag) auf die Großeltern anzuwenden sind, sagt der Wortlaut nicht. Das Modell setzt nur den Bedarf des Kindes (nach den Lebensverhältnissen der Eltern), die Eigeneinkünfte, den zumutbaren Stamm und die Leistungsfähigkeit ein.
* § 234 Abs 2 sagt „im Rang nach“ gegenüber dem Ehegatten, früheren Ehegatten, Vorfahren und Nachkommen näheren Grades; wie viel diese tatsächlich decken, ist Eingabe (`vorrangDeckt`).
* § 235 Abs 2 sagt „mit Ablauf von drei Jahren nach der Entbindung“; welcher Tag der letzte ist, sagt der Wortlaut nicht. Das Modell rechnet mit `Datum.plusJahre` und der dort dokumentierten Klemmregel für den 29. Februar. Es ist eine Verjährung („verjährt“), also wahrt eine Klage die Frist (§ 1497 ABGB, `NOR12019245`). Ein letzter Tag an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag ist es `offen` (Folgerung: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `ABGB.VerjaehrungKlage`). Lief die Frist am 22. März 2020, ist sie um bis zu 40 Tage länger (§ 2 1. COVID-19-JuBG). Zu § 235 selbst ist keine Entscheidung dazu gefunden (Abfragen am 23. 12. 2026, Justiz, Volltext: ‚§ 235 ABGB‘ mit ‚verjährt‘ ein Treffer aus 1993, zu § 1489; ‚§ 168 ABGB‘ mit ‚Entbindung‘ und ‚verjährt‘ kein Treffer).

## Befunde

* **§ 232: Großeltern schulden nur den Teil des Bedarfs, den die Eltern nicht leisten können, nach Abzug von Eigeneinkünften und zumutbarem Stamm, und nie mehr, als sie ohne Gefährdung des eigenen angemessenen Unterhalts leisten können (`grosseltern_hoechstens_frei`, `grosseltern_nur_subsidiaer`, `eltern_decken_alles_kein_grosselternunterhalt`, `mehr_elternbeitrag_weniger_grosselternunterhalt`).**
* **§ 233: Der Erbe haftet höchstens bis zum Wert der Verlassenschaft; was das Kind nach dem Verstorbenen erhält, wird angerechnet; die Lesarten gehen genau dann auseinander, wenn etwas erhalten wurde und die Verlassenschaft kleiner als der verbleibende Anspruch ist (`erben_hoechstens_verlassenschaft`, `lesarten233_ordnung`, `ohne_zuwendung_lesarten_gleich`).**
* **§ 234: Das Kind schuldet Unterhalt, wenn der Berechtigte sich nicht selbst erhalten kann und seine Pflicht nicht gröblich vernachlässigt hat; nachrangig, nach Abzug des zumutbaren Stamms, höchstens bis zur Gefährdung des eigenen angemessenen Unterhalts; mehrere Kinder anteilig nach ihren Kräften (`kind_schuldet234`, `betrag234_hoechstens_frei`, `anteile_hoechstens_gesamt`, `anteil_nach_kraeften`).**
* **§ 235: Der Vater ersetzt der Mutter die Kosten; die Forderung ist mit Ablauf von drei Jahren nach der Entbindung verjährt (`anspruch235_nur_vater`, `verjaehrt235_grenze`).** Ist der letzte Tag frei, genügt die Klage am nächsten Werktag.

**Annahmen:** (1) Beträge sind ganze Cent; Bedarf, Eigeneinkünfte, zumutbarer Stamm, der Beitrag der Eltern, der von Vorrangigen gedeckte Betrag und der Betrag, den der Verpflichtete ohne Gefährdung des eigenen angemessenen Unterhalts leisten kann (`frei`), sind Eingaben, die das Gericht festgestellt hat. (2) „Gröblich vernachlässigt“ ist eine Wertung (`Wertung`), ‚nicht imstande, sich selbst zu erhalten‘ eine Tatsache der Eingabe. (3) Anteile mehrerer Kinder werden mit ganzzahliger Division abgerundet; das Gesetz sagt nichts zur Rundung. (4) Daten sind gültige Kalendertage ab dem 1. 1. 2000 (`Datum.toTag` rechnet erst ab diesem Jahr); der letzte Tag der Frist des § 235 Abs 2 ist der Tag, den `Datum.plusJahre` liefert; die Klage wird gehörig fortgesetzt und hat Erfolg (§ 1497 ABGB). (5) Der Anspruch des § 235 setzt voraus, dass die Person Vater im Sinn der §§ 144 ff ist; das ist eine Tatsache der Eingabe.

## Nicht modelliert

* § 232: Die Prozentsatzmethode und die Anrechnung der Betreuung für Großeltern (nur „sinngemäß“ verwiesen), die Reihenfolge mehrerer Großeltern, Selbsterhaltungsfähigkeit und Unterhaltsvorschuss.
* § 233: Der Wert der Verlassenschaft im Einzelnen, die Anrechnung öffentlich-rechtlicher Leistungen im Einzelnen, der „voraussichtliche Eintritt“ der Selbsterhaltungsfähigkeit, der Rang mehrerer Kinder, die Wirkung der Einantwortung.
* § 234: Wann eine Vernachlässigung „gröblich“ ist; der Rang im Verhältnis zu Ehegatten und Vorfahren im Einzelnen; die Unterhaltsbemessung, die Verwirkung (Enterbung).
* § 235: Die Höhe der Kosten der Entbindung, der „weiteren Auslagen“; ob die Verjährung gehemmt oder unterbrochen ist (eine Behauptung macht das Ergebnis nach dem Ende `offen`); Ansprüche der Mutter gegen den Vater nach anderen Vorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232 bis 235 ABGB, OGH RS0130801, RS0047527 | `grosseltern_nur_subsidiaer`, `erben_hoechstens_verlassenschaft`, `lesarten233_ordnung`, `anteile_hoechstens_gesamt`, `verjaehrt235_grenze`

namespace AustrianLawLean.ABGB.UnterhaltVerwandte

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen

/-! ## § 232: Unterhalt der Großeltern -/

/-- § 232: Unterhalt der Großeltern in Cent. Der Bedarf ist der den Lebensverhältnissen der Eltern angemessene; die Großeltern schulden nur, was die Eltern nicht leisten können
    (`elternBeitrag`), gemindert um die Eigeneinkünfte und den zumutbaren Stamm des Enkels, und höchstens `frei` (was sie ohne Gefährdung des eigenen angemessenen Unterhalts
    leisten können). -/
def grosselternUnterhalt (bedarf elternBeitrag eigeneEinkuenfte zumutbarerStamm frei : Nat) : Nat :=
  min (bedarf - elternBeitrag - eigeneEinkuenfte - zumutbarerStamm) frei

/-- **Befund (§ 232 Satz 3):** Der Großelternunterhalt übersteigt nie den Betrag, den der Großelternteil ohne Gefährdung des eigenen angemessenen Unterhalts leisten kann. -/
theorem grosseltern_hoechstens_frei (b e i s f : Nat) : grosselternUnterhalt b e i s f ≤ f := by
  unfold grosselternUnterhalt; omega

/-- **Befund (§ 232 Satz 1, RS0130801):** Die Großeltern schulden höchstens den Teil des Bedarfs, den die Eltern nicht leisten können. -/
theorem grosseltern_nur_subsidiaer (b e i s f : Nat) : grosselternUnterhalt b e i s f ≤ b - e := by
  unfold grosselternUnterhalt; omega

/-- **Befund (§ 232 „soweit die Eltern … nicht imstande sind“):** Können die Eltern den ganzen Bedarf leisten, schulden die Großeltern nichts. -/
theorem eltern_decken_alles_kein_grosselternunterhalt (b e i s f : Nat) (h : b ≤ e) : grosselternUnterhalt b e i s f = 0 := by
  unfold grosselternUnterhalt; omega

/-- **Befund (§ 232):** Je mehr die Eltern leisten können, desto weniger schulden die Großeltern. -/
theorem mehr_elternbeitrag_weniger_grosselternunterhalt (b e e' i s f : Nat) (h : e ≤ e') :
    grosselternUnterhalt b e' i s f ≤ grosselternUnterhalt b e i s f := by
  unfold grosselternUnterhalt; omega

/-- **Befund (§ 232 Satz 2):** Je mehr der Enkel selbst hat (Eigeneinkünfte) oder je mehr Stamm ihm zumutbar ist, desto weniger schulden die Großeltern. -/
theorem eigenes_mindert_grosselternunterhalt (b e i i' s s' f : Nat) (hi : i ≤ i') (hs : s ≤ s') :
    grosselternUnterhalt b e i' s' f ≤ grosselternUnterhalt b e i s f := by
  unfold grosselternUnterhalt; omega

/-- Beispiele (Rechenbeispiele, keine Rechtsauskunft): Bedarf 800 Euro, die Eltern können 500 Euro leisten, der Enkel hat 100 Euro eigene Einkünfte; die Großeltern können
    höchstens 150 Euro leisten bzw. 500 Euro. -/
theorem grosseltern_beispiele :
    grosselternUnterhalt 80000 50000 10000 0 15000 = 15000 ∧ grosselternUnterhalt 80000 50000 10000 0 50000 = 20000 ∧
    grosselternUnterhalt 80000 80000 0 0 50000 = 0 ∧ grosselternUnterhalt 80000 50000 10000 20000 50000 = 0 := by
  decide

/-! ## § 233: Übergang der Unterhaltsschuld auf die Erben -/

/-- Wie § 233 Satz 1 bis 3 gelesen wird (siehe Wortlautfragen). -/
inductive Lesart233 where
  /-- Zuerst wird das Erhaltene auf den geschuldeten Unterhalt angerechnet, dann wird die Schuld auf den Wert der Verlassenschaft begrenzt. -/
  | anrechnungDannGrenze
  /-- Zuerst wird die Schuld auf den Wert der Verlassenschaft begrenzt, dann wird das Erhaltene angerechnet. -/
  | grenzeDannAnrechnung
  deriving DecidableEq, Repr

/-- § 233: Betrag, den die Erben dem Kind schulden, in Cent: `geschuldet` ist der Unterhalt bis zum voraussichtlichen Eintritt der Selbsterhaltungsfähigkeit, `erhalten` das, was das
    Kind nach dem Verstorbenen erhält, `verlassenschaft` ihr Wert. -/
def erbenUnterhalt (l : Lesart233) (geschuldet erhalten verlassenschaft : Nat) : Nat :=
  match l with
  | .anrechnungDannGrenze => min (geschuldet - erhalten) verlassenschaft
  | .grenzeDannAnrechnung => min geschuldet verlassenschaft - erhalten

/-- **Befund (§ 233 Satz 1 und 3):** In beiden Lesarten übersteigt die Schuld der Erben nie den Wert der Verlassenschaft und nie den geschuldeten Unterhalt. -/
theorem erben_hoechstens_verlassenschaft (l : Lesart233) (g e v : Nat) : erbenUnterhalt l g e v ≤ v ∧ erbenUnterhalt l g e v ≤ g := by
  cases l <;> simp only [erbenUnterhalt] <;> omega

/-- **Befund (§ 233 Satz 2):** Die zweite Lesart schuldet nie mehr als die erste. -/
theorem lesarten233_ordnung (g e v : Nat) : erbenUnterhalt .grenzeDannAnrechnung g e v ≤ erbenUnterhalt .anrechnungDannGrenze g e v := by
  simp only [erbenUnterhalt]; omega

/-- **Befund (§ 233):** Hat das Kind nichts nach dem Verstorbenen erhalten, gehen die Lesarten nicht auseinander. -/
theorem ohne_zuwendung_lesarten_gleich (g v : Nat) : erbenUnterhalt .anrechnungDannGrenze g 0 v = erbenUnterhalt .grenzeDannAnrechnung g 0 v := by
  simp only [erbenUnterhalt]; omega

/-- **Befund (§ 233):** Je mehr das Kind erhält, desto weniger schulden die Erben. -/
theorem mehr_erhalten_weniger_schuld (l : Lesart233) (g e e' v : Nat) (h : e ≤ e') : erbenUnterhalt l g e' v ≤ erbenUnterhalt l g e v := by
  cases l <;> simp only [erbenUnterhalt] <;> omega

/-- Beispiele: Geschuldet 100 000, erhalten 30 000, Verlassenschaft 50 000: die erste Lesart ergibt 50 000, die zweite 20 000; ist die Verlassenschaft groß genug, ergibt
    sich in beiden der verbleibende Anspruch 70 000. -/
theorem lesarten233_beispiel :
    erbenUnterhalt .anrechnungDannGrenze 100000 30000 50000 = 50000 ∧ erbenUnterhalt .grenzeDannAnrechnung 100000 30000 50000 = 20000 ∧
    erbenUnterhalt .anrechnungDannGrenze 100000 30000 500000 = 70000 ∧ erbenUnterhalt .grenzeDannAnrechnung 100000 30000 500000 = 70000 := by
  decide

/-! ## § 234: Unterhalt des Kindes gegenüber Eltern und Großeltern -/

/-- § 234 Abs 1: Das Kind schuldet Unterhalt, soweit der Berechtigte nicht imstande ist, sich selbst zu erhalten, und sofern er seine Unterhaltspflicht gegenüber dem Kind nicht
    gröblich vernachlässigt hat (`ja`: Anspruch dem Grunde nach; `nein`: kein Anspruch; `offen`: die Vernachlässigung ist offen). -/
def kindSchuldet234 (nichtImstandeSichZuErhalten : Bool) (groeblichVernachlaessigt : Wertung) : Wertung :=
  und (ofBool nichtImstandeSichZuErhalten) (nicht groeblichVernachlaessigt)

/-- **Befund (§ 234 Abs 1):** Der Anspruch besteht genau dann (feststehend), wenn der Berechtigte sich nicht selbst erhalten kann und seine Pflicht nicht gröblich vernachlässigt hat. -/
theorem kind_schuldet234 (b : Bool) (w : Wertung) :
    kindSchuldet234 b w = ja ↔ (b = true ∧ w = nein) := by
  cases b <;> cases w <;> simp [kindSchuldet234, Wertung.und, Wertung.nicht, ofBool]

/-- **Befund (§ 234 Abs 1):** Kann sich der Berechtigte selbst erhalten, besteht kein Anspruch, auch wenn die Vernachlässigung offen ist (feststehend schlägt offen). -/
theorem selbst_erhalten_kein_anspruch (w : Wertung) : kindSchuldet234 false w = nein := by
  cases w <;> rfl

/-- § 234 Abs 2 und 3: Betrag in Cent, den ein Kind allein schuldet: der Bedarf des Berechtigten, nach Abzug des von Vorrangigen (Ehegatte, früherer Ehegatte, Vorfahren,
    Nachkommen näheren Grades) gedeckten Betrags und des zumutbaren Stamms, höchstens `frei` (was das Kind ohne Gefährdung seines eigenen angemessenen Unterhalts leisten kann). -/
def betrag234 (bedarf vorrangDeckt zumutbarerStamm frei : Nat) : Nat :=
  min (bedarf - vorrangDeckt - zumutbarerStamm) frei

/-- **Befund (§ 234 Abs 3 Satz 2):** Das Kind schuldet nie mehr, als es ohne Gefährdung des eigenen angemessenen Unterhalts leisten kann. -/
theorem betrag234_hoechstens_frei (b v s f : Nat) : betrag234 b v s f ≤ f := by
  unfold betrag234; omega

/-- **Befund (§ 234 Abs 2 Satz 1):** Deckt ein Vorrangiger den ganzen Bedarf, schuldet das Kind nichts. -/
theorem vorrang_deckt_alles_nichts (b v s f : Nat) (h : b ≤ v) : betrag234 b v s f = 0 := by
  unfold betrag234; omega

/-- § 234 Abs 2 Satz 2: Mehrere Kinder leisten anteilig nach ihren Kräften: Anteil in Cent am Gesamtbetrag (abgerundet). `kraft` ist die Leistungsfähigkeit des Kindes,
    `summe` die aller Kinder. -/
def anteil234 (gesamt kraft summe : Nat) : Nat := gesamt * kraft / summe

/-- Hilfssatz: Die Summe der abgerundeten Quotienten ist höchstens der abgerundete Quotient der Summe. -/
private theorem div_add_div_le (x y n : Nat) (hn : 0 < n) : x / n + y / n ≤ (x + y) / n := by
  rw [Nat.le_div_iff_mul_le hn, Nat.add_mul]
  exact Nat.add_le_add (Nat.div_mul_le_self x n) (Nat.div_mul_le_self y n)

/-- **Befund (§ 234 Abs 2 Satz 2):** Zwei Kinder mit den Kräften `a` und `b` schulden zusammen nie mehr als den Gesamtbetrag. -/
theorem anteile_hoechstens_gesamt (g a b : Nat) : anteil234 g a (a + b) + anteil234 g b (a + b) ≤ g := by
  unfold anteil234
  by_cases h : a + b = 0
  · have ha : a = 0 := by omega
    have hb : b = 0 := by omega
    subst ha; subst hb; simp
  · calc g * a / (a + b) + g * b / (a + b) ≤ (g * a + g * b) / (a + b) := div_add_div_le _ _ _ (by omega)
      _ = g := by rw [← Nat.mul_add, Nat.mul_div_cancel _ (by omega)]

/-- **Befund (§ 234 Abs 2 Satz 2 „nach ihren Kräften“):** Ein Kind mit größerer Kraft schuldet nicht weniger als eines mit kleinerer. -/
theorem anteil_nach_kraeften (g a a' s : Nat) (h : a ≤ a') : anteil234 g a s ≤ anteil234 g a' s := by
  unfold anteil234
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Beispiele (Rechenbeispiele): Zwei Kinder mit Kräften 300 und 100 Euro teilen 400 Euro im Verhältnis 3 zu 1; Vorrangiger deckt einen Teil; Gefährdungsgrenze;
    gröbliche Vernachlässigung offen, feststehend, nicht. -/
theorem unterhalt234_beispiele :
    anteil234 40000 30000 40000 = 30000 ∧ anteil234 40000 10000 40000 = 10000 ∧ betrag234 90000 40000 10000 100000 = 40000 ∧
    betrag234 90000 40000 10000 30000 = 30000 ∧ kindSchuldet234 true offen = offen ∧ kindSchuldet234 true ja = nein ∧
    kindSchuldet234 true nein = ja := by
  decide

/-! ## § 235: Kosten der Entbindung -/

/-- § 235 Abs 1: Der Vater ersetzt der Mutter die Kosten der Entbindung, die Kosten ihres Unterhalts für die ersten acht Wochen nach der Entbindung und weitere durch die Entbindung
    notwendige Auslagen (alles in Cent). Ist die Person nicht Vater im Sinn der §§ 144 ff, besteht der Anspruch nicht (null). -/
def anspruch235 (istVater : Bool) (entbindung unterhaltAchtWochen weitereAuslagen : Nat) : Nat :=
  if istVater then entbindung + unterhaltAchtWochen + weitereAuslagen else 0

/-- **Befund (§ 235 Abs 1):** Ohne Vaterschaft besteht kein Anspruch. -/
theorem anspruch235_nur_vater (e u w : Nat) : anspruch235 false e u w = 0 := rfl

/-- **Befund (§ 235 Abs 1):** Der Vater schuldet die Summe der drei Posten. -/
theorem anspruch235_summe (e u w : Nat) : anspruch235 true e u w = e + u + w := rfl

/-- § 235 Abs 2: Der letzte Tag der Frist ist der Tag, den `Datum.plusJahre` drei Jahre nach der Entbindung liefert (§ 902 Abs 2 ABGB, Klemmregel). -/
def letzterTag235 (entbindung : Datum) : Datum := Datum.plusJahre entbindung 3

/-- § 235 Abs 2: Ist die Forderung verjährt, wenn am Tag `klage` geklagt wird? Am letzten Tag `nein`; ein freier letzter Tag rückt auf den nächsten Werktag. Ist eine Hemmung oder
    Unterbrechung behauptet, ist es nach dem Ende `offen`; ebenso, wenn die Klage vor der Entbindung liegt (die Eingaben passen nicht zusammen). -/
def verjaehrt235 (k : Grundlagen.Fristende.Fristkalender) (entbindung klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Datum.lt klage entbindung then .offen
  else ABGB.VerjaehrungKlage.verjaehrtBeiKlage k entbindung (letzterTag235 entbindung) klage hemmungBehauptet

/-- **Befund (§ 235 Abs 2 „mit Ablauf von drei Jahren“):** Bis zum letzten Tag der drei Jahre ist die Forderung nicht verjährt, für jeden Kalender. -/
theorem forderung235_bis_zum_letzten_tag (k : Grundlagen.Fristende.Fristkalender) (entbindung klage : Datum) (h : Bool)
    (hn : Datum.lt klage entbindung = false) (hz : Datum.le klage (letzterTag235 entbindung) = true) :
    verjaehrt235 k entbindung klage h = .nein := by
  simp [verjaehrt235, hn, ABGB.VerjaehrungKlage.klage_bis_zum_letzten_tag k entbindung _ klage h hz]

/-- **Befund (§ 235 Abs 2):** Entbindung am 27. 10. 2025, Ende am Freitag, 27. 10. 2028: an diesem Tag nicht verjährt, am 28. 10. verjährt, bei behaupteter Hemmung `offen`. Entbindung
    am 28. 10. 2025, Ende am Samstag, 28. 10. 2028: am Montag, 30. 10., nicht verjährt, am 31. 10. verjährt. Entbindung am 29. 2. 2024, Ende am Sonntag, 28. 2. 2027 (Klemmregel): am Montag,
    1. 3., nicht verjährt, am 2. 3. verjährt. Entbindung am 26. 3. 2024, Ende am Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. Klage am Tag vor der Entbindung `offen`, am selben Tag
    nicht verjährt. Entbindung am 31. 5. 2017, rechnerisches Ende 31. 5. 2020: 40 Tage länger (§ 2 1. COVID-19-JuBG), am 10. 7. 2020 nicht verjährt, am 11. 7. verjährt. -/
theorem verjaehrt235_grenze :
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 27⟩ ⟨2028, 10, 27⟩ false = .nein ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 27⟩ ⟨2028, 10, 28⟩ false = .ja ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 27⟩ ⟨2028, 10, 28⟩ true = .offen ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 28⟩ ⟨2028, 10, 30⟩ false = .nein ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 28⟩ ⟨2028, 10, 31⟩ false = .ja ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ false = .nein ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ false = .ja ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 31⟩ false = .ja ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 28⟩ ⟨2025, 10, 27⟩ false = .offen ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2025, 10, 28⟩ ⟨2025, 10, 28⟩ false = .nein ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2017, 5, 31⟩ ⟨2020, 7, 10⟩ false = .nein ∧
    verjaehrt235 (Grundlagen.Fristende.argKalender .offen) ⟨2017, 5, 31⟩ ⟨2020, 7, 11⟩ false = .ja := by
  decide +kernel

end AustrianLawLean.ABGB.UnterhaltVerwandte
