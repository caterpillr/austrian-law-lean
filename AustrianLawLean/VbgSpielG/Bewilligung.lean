import AustrianLawLean.VbgSpielG.Geldspielapparat
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg: Bewilligung von Spielapparaten (§ 2 Abs 2 bis 5 und § 4 Spielapparategesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000256 (Spielapparategesetz), Fassung in Kraft am 31. Dezember 2026.
Dokumentnummern: § 2 `LVB40042241` (seit 1. Juli 2022); die Fassung seit 4. April 2007 `LVB40003517` (bis 30. Juni 2022).

Zitate (wörtlich, gekürzt mit …):
* **§ 2 Abs 1** (LVB40042241): „Spielapparate dürfen nur mit Bewilligung der Bezirkshauptmannschaft aufgestellt oder betrieben werden.“
* **§ 2 Abs 2** (LVB40042241): „Eine Bewilligung darf nur erteilt werden, wenn der Bewilligungswerber, bei juristischen Personen oder Personengesellschaften des Unternehmensrechtes der Geschäftsführer (Abs. 12), 1. österreichischer Staatsbürger ist oder diesem nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen ist oder aufgrund der gewerberechtlichen Vorschriften zur Ausübung des Gastgewerbes im Inland berechtigt ist, 2. das 18. Lebensjahr vollendet hat, 3. den Hauptwohnsitz im Inland oder einem anderen Staat hat, …, 4. durch sein bisheriges Verhalten die Annahme rechtfertigt, dass er von der Bewilligung nicht in einer dem Gesetz widersprechenden Art und Weise Gebrauch machen wird und 5. glaubhaft macht, dass er und sein allfälliger Stellvertreter nach § 5 Abs. 1 der Verpflichtung des § 5 entsprechen können.“
* **§ 2 Abs 3** (LVB40042241): „Eine Bewilligung darf nur für eine feste Betriebsstätte erteilt werden. Wenn der Bewilligungswerber oder sein Geschäftsführer (Abs. 12) weder österreichischer Staatsbürger ist noch diesem nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen ist, so darf die Bewilligung nur für die Betriebsstätte, in der der Bewilligungswerber das Gastgewerbe ausübt, erteilt werden. Die Bewilligung darf weiters nur erteilt werden, wenn durch die Aufstellung oder den Betrieb des Spielapparates eine Verletzung öffentlicher Interessen, insbesondere solcher des Jugendschutzes, der Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit sowie der Vermeidung von Störungen des örtlichen Gemeinschaftslebens, nicht zu befürchten ist.“
* **§ 2 Abs 4** (LVB40042241): „Die Bewilligung ist auf längstens drei Jahre, im Falle einer neuerlichen Bewilligung für denselben Spielapparat auf längstens fünf Jahre zu befristen. …“
* **§ 2 Abs 5** (LVB40042241): „Je Betriebsstätte dürfen nicht mehr als drei Spielapparate bewilligt werden. Niemandem dürfen Spielapparate an mehr als zwei Betriebsstätten bewilligt werden.“

## Geltungsbeginn

Beantwortet wird die Fassung vom 31. Dezember 2026. Verglichen sind die Fassungen 1986, 1994, 1996, 2002, 2007 (ganze Gesetze) und
2026; Abs 2 bis 5 sind seit 4. April 2007 gleich geblieben (Stand 2007 und 2026 an den Schlüsselstellen, LVB40003517 und LVB40042241).
Vorher galten andere Regeln: Alter 21 (Z 2), „ordentlicher Wohnsitz“ bis 31. Dezember 1995, Befristung auf ein Jahr (1986 bis 31. Juli 1996) bzw.
drei Jahre ohne Verlängerung (1996 bis 2007), Obergrenze drei Apparate je Person statt zwei Betriebsstätten. `erteilbar`,
`befristungZulaessig` und die Obergrenzen sagen für einen Stichtag oder Beginn vor dem 4. April 2007 `offen`.

Das Alter (Abs 2 Z 2) wird über `Vollendung` gerechnet. Die Tage der Vollendung sind eine Lesart: nach VwGH 95/08/0240 mit Ablauf des
Tages vor dem Geburtstag, nach VwGH 84/03/0354 am Geburtstag. Ergeben beide dasselbe, gilt es; sonst ist es `offen`.

## Lesarten

* **„darf nur erteilt werden, wenn“** (Abs 2 und 3) nennt notwendige Bedingungen. Dass sie erfüllt sind, ergibt noch keinen
  Anspruch: `erteilbar` sagt nie `ja`, sondern `nein` (ein Hindernis steht fest) oder `offen` (nach den Eingaben steht keines
  fest; die Behörde entscheidet). Die Obergrenzen des Abs 5 und das Verbot des § 4 sind ebenfalls Hindernisse.
* **„Staatsbürger“ in Abs 3** umfasst die Gleichgestellten (EU, Staatsvertrag). Die Gastgewerbe-Berechtigung nach Abs 2 Z 1 zählt
  für Abs 3 nicht als Staatsbürgerschaft; es gilt dann die Gastgewerbe-Betriebsstätte.
* **Zählung in Abs 5 Satz 2**: Die Betriebsstätten zählen über alle Bewilligungen derselben Person, auch in verschiedenen Gemeinden.
  Das ist eine Lesart des Wortes „niemandem“.
* **Befristung**: drei Jahre ab dem Beginn, fünf Jahre bei Verlängerung für denselben Apparat; `Datum.plusJahre` zählt die Jahre.
  Ob der Beginntag mitzählt, sagt der Text nicht: Ein Ende genau drei (fünf) Jahre nach dem Beginn ist deshalb `offen`, ein früheres
  zulässig, ein späteres nicht. Ein Ende vor dem Beginn ist keine sinnvolle Eingabe (`offen`). Eine Bewilligung darf kürzer sein (Abs 4 „längstens“).
* **§ 3**: Welche Apparate keine Bewilligung brauchen, rechnet `VbgSpielG/Ausnahmen.lean`. `erteilbar`, die Befristung und die
  Obergrenzen gelten nur für Apparate, die unter § 2 fallen; das ist vorausgesetzt.
* **Geschäftsführer** (Abs 12): Bei juristischen Personen ist die Person nach Abs 2 der Geschäftsführer; das Modell nimmt die Eingaben
  so, wie sie für diese Person gelten.

## Rechtsprechung

Abgefragt am 31. Dezember 2026.
* VwGH 2008/02/0359 (20. März 2009), Rechtssatz (Zusammenfassung): Wer eine Bewilligung nach dem Vorarlberger Gesetz versagt bekommt,
  ist nicht in seinen Rechten verletzt, wenn die Ausspielung nicht zu den vom Bundesmonopol ausgenommenen Glücksspielautomaten
  gehört. Die Entscheidung erging zum Glücksspielgesetz vor der Novelle BGBl. I Nr. 73/2010; der Satz betrifft den Geltungsbereich (dort zu elektronischen Lotterien) und die Lesart zu § 1 Abs 5, nicht die Voraussetzungen des § 2 Abs 2 bis 5.
* Die Lesart zu Abs 2 Z 2 (Alter) stützt sich auf VwGH 95/08/0240 und 84/03/0354 (siehe `Grundlagen/Vollendung.lean`), nicht auf
  eine Entscheidung zum Spielapparategesetz.

## Befunde

* Ein feststehender Mangel ist „nein“, auch wenn eine Wertung offen ist, zum Beispiel ohne Hauptwohnsitz (`vbg_bew_feststehend_schlaegt_offen`).
* Auch ohne jedes festgestellte Hindernis folgt aus dem Gesetz kein Anspruch auf die Bewilligung (`erteilbar_nie_ja`). Ein Geldspielapparat
  oder ein vierter Apparat am selben Standort ist ausgeschlossen (`vbg_bew_hindernis_abs5_und_verbot`).
* Wer weder österreichischer Staatsbürger noch gleichgestellt ist, bekommt die Bewilligung nur für die Gastgewerbe-Betriebsstätte
  (`nur_gastgewerbe_betriebsstaette`).
* Die Höchstdauer ist drei Jahre, bei neuerlicher Bewilligung für denselben Apparat fünf; ein Ende genau am Jahrestag
  bleibt `offen` (`vbg_bew_befristung_drei_jahre`, `vbg_bew_befristung_erneut_fuenf_jahre`). Vor dem 4. April 2007 gab es die Verlängerungsregel nicht: `vbg_bew_befristung_vor_2007` sagt `offen`.
* Die Obergrenzen gelten je Betriebsstätte (drei Apparate) und je Person (zwei Betriebsstätten), also bis zu sechs Apparate für eine Person
  an zwei Lokalen (`drei_je_betriebsstaette`, `zwei_betriebsstaetten_je_person`).

## Nicht modelliert

* § 2 Abs 6 bis 7 (Gutachten, Unterlagen, Stellungnahme der Standortgemeinde): Verfahren, keine Voraussetzung in den Eingaben.
* § 2 Abs 6a (elektronische Register): Nachweisform.
* § 2 Abs 8 (Plakette): Pflicht der Behörde; Aussehen und Beschaffenheit der Plakette regelt eine eigene Verordnung (nicht gerechnet).
* § 3 (Ausnahmen von § 2): eigenes Modul `VbgSpielG/Ausnahmen.lean`.
* § 2 Abs 9 bis 11 (Widerruf, Zurücklegung, Ruhen): Wertungen über wiederholte Missachtung, nicht als Ergebnis gerechnet.
* § 2 Abs 12 (Genehmigung des Geschäftsführers und Verbot der Verpachtung) und Abs 13 (Wohnsitz bekannt): Pflichten, keine Bewilligungsvoraussetzung.
* § 5 Abs 1 (Stellvertreter): siehe `VbgSpielG/Betrieb.lean`.
* Bedingungen und Auflagen nach Abs 4 Satz 2: Ermessen der Behörde.

## Stellen ohne eigene Rechnung

@nicht-modelliert 20000256/p2@LVB40042241/abs4/satz2: Bedingungen und Auflagen im Bescheid
@nicht-modelliert 20000256/p2@LVB40042241/abs6/satz1-2: Unterlagen und Gutachten im Verfahren
@nicht-modelliert 20000256/p2@LVB40042241/abs6a: Nachweise aus Registern
@nicht-modelliert 20000256/p2@LVB40042241/abs7/satz1-2: Stellungnahme der Standortgemeinde
@nicht-modelliert 20000256/p2@LVB40042241/abs8/satz1-2: Plakette
@nicht-modelliert 20000256/p2@LVB40042241/abs9: Widerruf der Bewilligung
@nicht-modelliert 20000256/p2@LVB40042241/abs10: Zurücklegen der Bewilligung
@nicht-modelliert 20000256/p2@LVB40042241/abs11/satz1-2: Ruhen der Bewilligung
@nicht-modelliert 20000256/p2@LVB40042241/abs12/satz1-5: Geschäftsführer
@nicht-modelliert 20000256/p2@LVB40042241/abs13/satz1-2: Bekanntgabe des Hauptwohnsitzes, Änderungsvermerk
-/
-- Modultabelle: § 2 Abs 2 bis 5 Vlbg SpielapparateG | `vbg_bew_feststehend_schlaegt_offen`, `erteilbar_nie_ja`, `vbg_bew_befristung_drei_jahre`, `drei_je_betriebsstaette`

namespace AustrianLawLean.VbgSpielG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgSpielG.Geldspielapparat (Geraet Wirkung verbotenAm beispielGeraet)

/-- Die Person nach § 2 Abs 2 (der Bewilligungswerber, bei juristischen Personen der Geschäftsführer). -/
structure Person where
  /-- Österreichischer Staatsbürger oder nach dem Recht der Europäischen Union oder einem Staatsvertrag gleichgestellt (§ 2 Abs 2 Z 1 erster Teil, Abs 3). Tatsache. -/
  staatsbuerger : Bool
  /-- Berechtigt zur Ausübung des Gastgewerbes im Inland (§ 2 Abs 2 Z 1 zweiter Teil). Tatsache. -/
  gastgewerbeBerechtigt : Bool
  /-- Geburtstag (§ 2 Abs 2 Z 2); der Tag ist die kleinste Einheit. -/
  geburt : Datum
  /-- Hauptwohnsitz im Inland oder in einem gleichbehandelten Staat (§ 2 Abs 2 Z 3). Tatsache. -/
  hauptwohnsitz : Bool
  /-- Das bisherige Verhalten rechtfertigt die Annahme, dass die Bewilligung gesetzmäßig genutzt wird (§ 2 Abs 2 Z 4). Wertung. -/
  verhalten : Wertung
  /-- Glaubhaft gemacht, dass die Pflichten nach § 5 erfüllt werden können (§ 2 Abs 2 Z 5). Wertung. -/
  glaubhaft : Wertung

/-- Ein Bewilligungsantrag: die Person, der Tag der Prüfung und die Lage der Betriebsstätte. -/
structure Antrag where
  /-- Die Person nach Abs 2. -/
  person : Person
  /-- Der Tag, an dem die Voraussetzungen geprüft werden. -/
  stichtag : Datum
  /-- Die Betriebsstätte ist fest (§ 2 Abs 3 Satz 1). Tatsache. -/
  festeBetriebsstaette : Bool
  /-- Die Betriebsstätte ist die, in der die Person das Gastgewerbe ausübt (§ 2 Abs 3 Satz 2). Tatsache. -/
  gastgewerbeBetriebsstaette : Bool
  /-- Keine Verletzung öffentlicher Interessen ist zu befürchten (§ 2 Abs 3 Satz 3). Wertung. -/
  oeffentlicheInteressen : Wertung
  /-- Am Standort schon bewilligte Spielapparate, ohne den beantragten (§ 2 Abs 5 Satz 1). Tatsache. -/
  bereitsAmStandort : Nat
  /-- Andere Betriebsstätten derselben Person mit bewilligten Spielapparaten (§ 2 Abs 5 Satz 2). Tatsache. -/
  andereStandorte : Nat
  /-- Das Gerät, für das die Bewilligung beantragt wird (§ 4). -/
  geraet : Geraet
  /-- Die Wirkung des Spiels auf den Spieler (§ 4). -/
  wirkung : Wirkung

/-- § 2 Abs 2 Z 2: das 18. Lebensjahr ist vollendet. Beide Lesarten (Ablauf des Vortags, Geburtstag) müssen übereinstimmen,
sonst ist es `offen` (siehe Dateikopf). -/
def achtzehnVollendet (geburt stichtag : Datum) : Wertung :=
  Vollendung.einig (fun l => Datum.le (Vollendung.tag l geburt 18) stichtag)

/-- Die persönlichen Voraussetzungen des § 2 Abs 2 Z 1 bis 5. Ein feststehender Mangel ist `nein`, eine Wertung nur `offen`. -/
def persoenlich (a : Antrag) : Wertung :=
  und (oder (ofBool a.person.staatsbuerger) (ofBool a.person.gastgewerbeBerechtigt))
    (und (achtzehnVollendet a.person.geburt a.stichtag)
      (und (ofBool a.person.hauptwohnsitz) (und a.person.verhalten a.person.glaubhaft)))

/-- Die Betriebsstätte nach § 2 Abs 3: fest; wer weder Staatsbürger noch gleichgestellt ist, nur die Gastgewerbe-Betriebsstätte.

    @key 20000256/p2/abs3/satz1-2 -/
def betriebsstaette (a : Antrag) : Wertung :=
  und (ofBool a.festeBetriebsstaette)
    (if a.person.staatsbuerger then ja else ofBool a.gastgewerbeBetriebsstaette)

/-- Die Fassung seit 4. April 2007: Volljährigkeit mit 18 Jahren, Hauptwohnsitz, Befristung und Obergrenzen je Betriebsstätte
und je Person in ihrer jetzigen Form (Vergleich mit der Cache-Fassung 2007 und der Fassung 2026 an den Schlüsselstellen). -/
def fassungAb2007 : Datum := ⟨2007, 4, 4⟩

/-- Die Bewilligung endet spätestens drei Jahre nach ihrem Beginn, bei neuerlicher Bewilligung für denselben Apparat fünf
Jahre (§ 2 Abs 4, „längstens“). Die Jahre zählt `Datum.plusJahre`; genau am Jahrestag des Beginns ist das Ende `offen` (der Text
sagt nicht, ob der Beginntag mitzählt). `offen` auch vor dem 4. April 2007 (Vorfassung ohne Verlängerungsregel) und für ein Ende
vor dem Beginn.

    @key 20000256/p2/abs4/satz1 -/
def befristungZulaessig (neuerlich : Bool) (beginn ende : Datum) : Wertung :=
  let grenze := Datum.plusJahre beginn (if neuerlich then 5 else 3)
  if Datum.le fassungAb2007 beginn && Datum.le beginn ende then
    if Datum.lt ende grenze then ja else if Datum.le ende grenze then offen else nein
  else offen

/-- Je Betriebsstätte nicht mehr als drei bewilligte Spielapparate (§ 2 Abs 5 Satz 1). Vor dem 4. April 2007 `offen`.

    @key 20000256/p2/abs5/satz1 -/
def hoechstensDreiJeBetriebsstaette (stichtag : Datum) (anzahl : Nat) : Wertung :=
  if Datum.le fassungAb2007 stichtag then ofBool (decide (anzahl ≤ 3)) else offen

/-- Nicht mehr als zwei Betriebsstätten mit bewilligten Spielapparaten je Person (§ 2 Abs 5 Satz 2, Lesart der Zählung).

    @key 20000256/p2/abs5/satz2 -/
def hoechstensZweiBetriebsstaetten (stichtag : Datum) (anzahl : Nat) : Wertung :=
  if Datum.le fassungAb2007 stichtag then ofBool (decide (anzahl ≤ 2)) else offen

/-- Die Hindernisse einer Bewilligung nach § 2 Abs 2, 3 und 5 und § 4: Person, Betriebsstätte, öffentliche Interessen,
Obergrenzen (mit dem beantragten Apparat gezählt) und das Verbot des § 4. Ergebnis `nein`, sobald ein Hindernis feststeht,
sonst `offen`, nie `ja`: die Bedingungen sind nur notwendig („darf nur erteilt werden, wenn“). Vor dem 4. April 2007 `offen`
(Vorfassung mit Alter 21 und anderer Obergrenze nicht gerechnet).
    @key 20000256/p2/abs1
    @key 20000256/p2/abs2
    @key 20000256/p2/abs3/satz3 -/
def erteilbar (a : Antrag) : Wertung :=
  if Datum.le fassungAb2007 a.stichtag then
    match und (persoenlich a) (und (betriebsstaette a) (und a.oeffentlicheInteressen
      (und (hoechstensDreiJeBetriebsstaette a.stichtag (a.bereitsAmStandort + 1))
        (und (hoechstensZweiBetriebsstaetten a.stichtag (a.andereStandorte + 1))
          (nicht (verbotenAm a.stichtag a.geraet a.wirkung)))))) with
    | nein => nein
    | _ => offen
  else offen

/-! ## Beispielperson

Eine Person mit österreichischer Staatsbürgerschaft, Hauptwohnsitz im Inland, geboren am 17. Mai 1990, ohne Auffälligkeit.
Die Tatsachen sind Annahmen dieses Beispiels. -/

/-- Beispiel: eine Staatsbürgerin im Inland, volljährig, mit gutem bisherigen Verhalten und glaubhaften Angaben. -/
def beispielPerson : Person :=
  { staatsbuerger := true, gastgewerbeBerechtigt := false, geburt := ⟨1990, 5, 17⟩, hauptwohnsitz := true,
    verhalten := ja, glaubhaft := ja }

/-- Beispiel: ein Antrag für eine feste Betriebsstätte, öffentliche Interessen gewahrt. -/
def beispielAntrag : Antrag :=
  { person := beispielPerson, stichtag := ⟨2026, 12, 31⟩, festeBetriebsstaette := true,
    gastgewerbeBetriebsstaette := false, oeffentlicheInteressen := ja, bereitsAmStandort := 0, andereStandorte := 0,
    geraet := beispielGeraet, wirkung := ⟨nein, nein⟩ }

/-! ## Sätze -/

/-- Ein feststehender Mangel schlägt eine offene Wertung: kein Hauptwohnsitz im Inland ist „nein“, auch wenn das Verhalten offen ist. -/
theorem vbg_bew_feststehend_schlaegt_offen :
    persoenlich { beispielAntrag with person := { beispielPerson with hauptwohnsitz := false, verhalten := offen } } = nein := by
  decide

/-- Eine Person ohne Staatsbürgerschaft, aber mit Gastgewerbe-Berechtigung. -/
def gastwirtAusland : Person := { beispielPerson with staatsbuerger := false, gastgewerbeBerechtigt := true }

/-- Ein Antrag für eine Wohnung, die nicht die Gastgewerbe-Betriebsstätte ist. -/
def antragWohnung : Antrag := { beispielAntrag with person := gastwirtAusland, gastgewerbeBetriebsstaette := false }

/-- Ein Antrag für die Gastgewerbe-Betriebsstätte derselben Person. -/
def antragGastgewerbe : Antrag := { beispielAntrag with person := gastwirtAusland, gastgewerbeBetriebsstaette := true }

/-- Wer weder Staatsbürger noch gleichgestellt ist, bekommt die Bewilligung nur für die Gastgewerbe-Betriebsstätte (§ 2 Abs 3 Satz 2). -/
theorem nur_gastgewerbe_betriebsstaette : betriebsstaette antragWohnung = nein := by
  decide

/-- Dieselbe Person bekommt die Bewilligung für die Gastgewerbe-Betriebsstätte. Beispiel. -/
example : betriebsstaette antragGastgewerbe = ja := by
  decide

/-- Die Volljährigkeit nach § 2 Abs 2 Z 2 ist am Tag vor dem 18. Geburtstag nach der Lesart „Ablauf des Vortags“ erreicht,
am Geburtstag selbst nach der anderen Lesart: am 31. Dezember 2026 für eine am 1. Jänner 2009 Geborene ist es offen. -/
example : achtzehnVollendet ⟨2009, 1, 1⟩ ⟨2026, 12, 31⟩ = offen := by decide

/-- Am 30. Dezember ist das Alter noch nicht vollendet, am Geburtstag (1. Jänner) ist es vollendet. Beispiel. -/
example : achtzehnVollendet ⟨2009, 1, 1⟩ ⟨2026, 12, 30⟩ = nein ∧ achtzehnVollendet ⟨2009, 1, 1⟩ ⟨2027, 1, 1⟩ = ja := by decide

/-- Eine Bewilligung ab dem 1. März 2026 darf bis zum 28. Februar 2029 gelten, nicht bis zum 2. März 2029; der 1. März 2029 ist
`offen` (§ 2 Abs 4, drei Jahre). -/
theorem vbg_bew_befristung_drei_jahre :
    befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 2, 28⟩ = ja ∧ befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = offen ∧
      befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = nein := by
  decide

/-- Bei einer neuerlichen Bewilligung für denselben Apparat gelten fünf Jahre (§ 2 Abs 4). -/
theorem vbg_bew_befristung_erneut_fuenf_jahre :
    befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ = ja ∧ befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = offen ∧
      befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = nein := by
  decide

/-- Erste Tage der Fassung, ein Ende vor dem Beginn und die Obergrenzen vor 2007. Beispiel. -/
example : befristungZulaessig false ⟨2007, 4, 4⟩ ⟨2008, 1, 1⟩ = ja ∧ befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2020, 1, 1⟩ = offen ∧
    hoechstensDreiJeBetriebsstaette ⟨2007, 4, 3⟩ 1 = offen ∧ hoechstensZweiBetriebsstaetten ⟨2007, 4, 3⟩ 1 = offen := by decide

/-- Aus den notwendigen Bedingungen folgt nie ein `ja` (§ 2 Abs 2 und 3, „darf nur erteilt werden, wenn“). -/
theorem erteilbar_nie_ja (a : Antrag) : erteilbar a ≠ ja := by
  unfold erteilbar
  split
  · split <;> simp
  · simp

/-- Ein vierter Apparat am Standort, eine dritte Betriebsstätte und ein Geldspielapparat sind Hindernisse (§ 2 Abs 5, § 4);
der dritte Apparat und die zweite Betriebsstätte sind es nicht. -/
theorem vbg_bew_hindernis_abs5_und_verbot :
    erteilbar { beispielAntrag with bereitsAmStandort := 3 } = nein ∧ erteilbar { beispielAntrag with bereitsAmStandort := 2 } = offen ∧
      erteilbar { beispielAntrag with andereStandorte := 2 } = nein ∧ erteilbar { beispielAntrag with andereStandorte := 1 } = offen ∧
      erteilbar { beispielAntrag with geraet := { beispielGeraet with vermoegenswert := true } } = nein ∧
      erteilbar { beispielAntrag with wirkung := ⟨ja, nein⟩ } = nein ∧ erteilbar { beispielAntrag with wirkung := ⟨nein, ja⟩ } = nein := by
  decide

/-- Ein feststehender Mangel ist „nein“, eine offene Wertung bleibt „offen“. Beispiel. -/
example : erteilbar { beispielAntrag with person := { beispielPerson with verhalten := offen } } = offen ∧
    erteilbar { beispielAntrag with oeffentlicheInteressen := nein } = nein ∧
    erteilbar { beispielAntrag with festeBetriebsstaette := false } = nein ∧
    persoenlich { beispielAntrag with person := { beispielPerson with staatsbuerger := false } } = nein ∧
    erteilbar antragGastgewerbe = offen ∧ erteilbar beispielAntrag = offen := by decide

/-- Vor dem 4. April 2007 ist die Befristung am Beginn `offen`: die Vorfassung ist nicht gerechnet. -/
theorem vbg_bew_befristung_vor_2007 : befristungZulaessig false ⟨2007, 4, 3⟩ ⟨2010, 4, 3⟩ = offen := by decide

/-- Drei Apparate je Betriebsstätte sind zulässig, der vierte nicht (§ 2 Abs 5 Satz 1). -/
theorem drei_je_betriebsstaette :
    hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 3 = ja ∧ hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 4 = nein := by
  decide

/-- Zwei Betriebsstätten je Person sind zulässig, die dritte nicht (§ 2 Abs 5 Satz 2). Die Apparate zählen nicht mit: Ein Lokal
mit drei Apparaten und ein zweites mit drei sind zulässig; ein drittes Lokal nicht. -/
theorem zwei_betriebsstaetten_je_person :
    hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 2 = ja ∧ hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 3 = nein := by
  decide

/-- Beispiel für § 2 Abs 5: zwei Lokale mit je drei Apparaten sind zulässig. -/
example : hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 3 = ja ∧ hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 2 = ja := by decide

/-- Vor dem 4. April 2007 gilt die Vorfassung: die Bewilligung ist `offen` (Alter 21, Obergrenze je Person). -/
example : erteilbar { beispielAntrag with stichtag := ⟨2007, 4, 3⟩ } = offen := by decide

/-- Jeder persönliche Mangel allein schließt aus, auch ohne die übrigen; die Fassung zählt ab dem 4. April 2007 selbst, und ein
Ende am Tag des Beginns ist zulässig. -/
theorem vbg_bew_randfaelle :
    persoenlich { beispielAntrag with person := { beispielPerson with verhalten := nein } } = nein ∧
      persoenlich { beispielAntrag with person := { beispielPerson with glaubhaft := nein } } = nein ∧
      erteilbar { beispielAntrag with person := { beispielPerson with verhalten := nein } } = nein ∧
      befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = ja ∧
      hoechstensDreiJeBetriebsstaette ⟨2007, 4, 4⟩ 1 = ja ∧ hoechstensZweiBetriebsstaetten ⟨2007, 4, 4⟩ 1 = ja ∧
      erteilbar { beispielAntrag with stichtag := ⟨2007, 4, 4⟩, bereitsAmStandort := 3 } = nein := by
  decide +kernel

/-- Die Person des Gastgewerbe-Antrags ist kein Staatsbürger. Beispiel. -/
example : antragGastgewerbe.person.staatsbuerger = false := by decide

end AustrianLawLean.VbgSpielG.Bewilligung
