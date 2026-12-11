import AustrianLawLean.ABGB.Adoption
import AustrianLawLean.ABGB.AdoptionWirkung
import AustrianLawLean.ABGB.AdoptionEnde
import AustrianLawLean.ABGB.Name
import AustrianLawLean.ABGB.Erbrecht

/-!
# Fall 1.12: Stefan nimmt Jonas an Kindesstatt an

## Sachverhalt

Stefan Huber (geboren am 12. März 1990) ist seit 2022 mit Mara verheiratet; die beiden führen den
gemeinsamen Familiennamen Huber. Maras Sohn Jonas (geboren am 1. Juni 2014, heute 12 Jahre alt, also
unmündig) heißt Berger, so wie der Name, den Mara bei seiner Geburt führte. Sein leiblicher Vater Peter
hat sich seit Jahren nicht gemeldet und bezahlt keinen Unterhalt. Stefan hat außerdem eine leibliche
Tochter, Lea. Am 5. Dezember 2026 schließen Stefan und Mara, diese als gesetzliche Vertreterin von Jonas,
den schriftlichen Annahmevertrag. Peter verweigert die Zustimmung, ohne einen Grund zu nennen.

Darf das Gericht die Annahme bewilligen, was ändert sich für Jonas (Familie, Name, Erbrecht, Unterhalt)
und wie wäre es, wenn Peter unbekannten Aufenthalts wäre, Stefan erst 24 wäre oder wenn es um die
Annahme eines Erwachsenen ginge?

## Was der Fall zeigt

Der Fall verbindet §§ 191 bis 196 (Voraussetzungen, Zustimmung, Anhörung), §§ 197 bis 199 (Wirkungen),
§§ 200 bis 203 (Widerruf und Aufhebung) und schließt an Erbrecht (gesetzliche Erbfolge) und Namensrecht an.
* **Die Zustimmung des Vaters fehlt, ist aber ersetzbar:** Peters Zustimmung (§ 195 Abs 1 Z 1) fehlt;
  weil keine gerechtfertigten Gründe für die Weigerung vorliegen, hat das Gericht sie auf Antrag
  zu ersetzen (Abs 3). Bis dahin ist die Annahme nicht bewilligbar (`peter_verweigert`). Maras Rechte
  nach § 195 Abs 1 Z 1, 2 und 5 entfallen, weil sie den Vertrag als gesetzliche Vertreterin geschlossen
  hat (Abs 2).
* **Varianten:** Ist Peters Aufenthalt seit mindestens sechs Monaten unbekannt, entfällt sein
  Zustimmungsrecht (`variante_aufenthalt_unbekannt`). Wäre Stefan 24, steht § 193 Abs 1 entgegen
  (`variante_zu_jung`).
* **Wirkung auf die Familie:** Bei der Annahme des Kindes des Ehegatten erlöschen die familienrechtlichen
  Beziehungen nur zum anderen Elternteil und dessen Verwandten (§ 197 Abs 4): Jonas bleibt Maras Kind.
  Peters Unterhaltspflicht bleibt aber aufrecht, im Nachrang hinter Stefan (§ 198).
* **Wahlkind erbt von beiden Seiten:** Jonas wird gesetzlicher Erbe nach Stefan (mit Mara und Lea je ein
  Drittel) und bleibt gesetzlicher Erbe nach Peter (§ 199 Abs 1: mit Peters anderem Kind je die Hälfte).
  Nach Jonas selbst erben bei Kinderlosigkeit Stefan und Mara je zur Hälfte, Peter nichts (§ 199 Abs 3
  und 2). Stirbt Stefan vor ihm, tritt sein Stamm an seine Stelle (§ 199 Abs 2: „und deren Nachkommen“),
  also Stefans Tochter Lea als Wahlschwester: Lea und Mara je zur Hälfte, Peter nichts; erst wenn auch Lea
  fehlt, erben Mara und Peter je die Hälfte (`jonas_erbt_beide_seiten`).
* **Name:** Die Annahme ist ein Anlass, den Familiennamen des Kindes erneut zu bestimmen (§ 157 Abs 2).
  Ohne Erklärung bleibt Jonas Berger; bestimmen die Eltern den gemeinsamen Namen Huber, heißt er Huber
  (`jonas_name`).
* **Erwachsenenadoption:** Das volljährige Wahlkind braucht einen Nachweis eines engen Verhältnisses
  (§ 194 Abs 1 Satz 2), schließt den Vertrag selbst, und seine Eltern haben nur ein Recht auf Anhörung,
  keines auf Zustimmung (`erwachsenenadoption`).
* **Ende:** Eine Aufhebung auf gemeinsamen Antrag ist möglich; die Beziehungen zu Peter leben dann wieder
  auf (`aufhebung_jonas`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026. Der Wortlaut steht in den importierten Modulen: ABGB § 157
(`NOR40146752`), § 191 (`NOR40192993`), § 192 (`NOR40192994`), § 193 (`NOR40168299`), § 194
(`NOR40192995`), § 195 (`NOR40192968`), § 196 (`NOR40193043`), § 197 (`NOR40154952`), § 198
(`NOR40146810`), § 199 (`NOR40172811`), § 200 (`NOR40192997`), § 201 (`NOR40192998`), § 202
(`NOR40192999`), § 203 (`NOR40146818`); Erbfolge nach § 744 ABGB aus `Erbrecht`.

## Nicht modelliert

* Das Verfahren, die Bewilligung selbst, ob die Annahme dem Wohl von Jonas dient (Wertungsparameter
  `wohlUndBeziehung`, hier als `Wertung.ja` gesetzt), ob ein überwiegendes Anliegen von Stefans leiblicher
  Tochter Lea entgegensteht (Wertungsparameter `anliegenLeiblichenKindes`, hier als `Wertung.nein` gesetzt),
  ob Peters Weigerung ohne Grund ungerechtfertigt ist (`weigerungGerechtfertigt := Wertung.nein`) und
  Verfahrenskosten.
* Die Höhe des Unterhalts (siehe `Unterhalt.lean`), Obsorge nach der Annahme, Staatsbürgerschaft,
  Pflichtteil von Jonas, die dritte und vierte Linie in der Erbfolge.
* Gemeinsame Annahme durch eingetragene Partner und Lebensgefährten: siehe `ABGB/Adoption.lean`
  (Abschnitt „Spannungen“, VfGH G119-120/2014 und G247/2021).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Stiefkindadoption

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB
open AustrianLawLean.ABGB.Adoption
open AustrianLawLean.ABGB.AdoptionWirkung
open AustrianLawLean.ABGB.AdoptionEnde
open AustrianLawLean.ABGB.Erbrecht

/-- Stefan, Jahrgang 1990 (36 Jahre). -/
def stefan : Annehmender := { geburt := ⟨1990, 3, 12⟩ }

/-- Jonas, geboren 1. Juni 2014 (12 Jahre, unmündig). -/
def jonas : Wahlkind := { geburt := ⟨2014, 6, 1⟩ }

/-- Tag des Vertrags. Der Fall rechnet auch die Voraussetzungen vereinfachend an diesem Tag; maßgeblich
    wäre der Tag der gerichtlichen Beschlussfassung (OGH 2 Ob 201/06g), der hier nicht anders liegt. -/
def vertragstag : Datum := ⟨2026, 12, 5⟩

/-- Maras Rechte nach § 195 Abs 1 Z 1, 2 und 5: Sie hat als gesetzliche Vertreterin den Vertrag
    geschlossen, ihr Zustimmungsrecht entfällt (Abs 2). -/
def zMara : List Zustimmungsberechtigter :=
  [ { art := .eltern, vertragAlsVertreterGeschlossen := true },
    { art := .ehegatteAnnehmender, vertragAlsVertreterGeschlossen := true },
    { art := .gesetzlicherVertreter, vertragAlsVertreterGeschlossen := true } ]

/-- Peter verweigert ohne Grund: Zustimmung nach § 195 Abs 1 Z 1 fehlt (aber ersetzbar).
    **Wertungsannahme:** `weigerungGerechtfertigt := Wertung.nein` (Sachverhalt: „ohne einen Grund zu nennen“). -/
def peterVerweigert : Zustimmungsberechtigter :=
  { art := .eltern, weigerungGerechtfertigt := .nein }

/-- Die Lage, wenn Peter verweigert.
    **Wertungsannahmen:** `wohlUndBeziehung := Wertung.ja`, `anliegenLeiblichenKindes := Wertung.nein`
    (kein entgegenstehendes überwiegendes Anliegen von Stefans Tochter Lea angenommen); bei
    `peterVerweigert` `weigerungGerechtfertigt := Wertung.nein`. -/
def lage : Lage :=
  { antrag := { erster := stefan, ehe := .verheiratet { leiblichesKindDesAnderen := true } }
    wahlkind := jonas
    stichtag := vertragstag
    zustimmungen := peterVerweigert :: zMara
    wohlUndBeziehung := .ja
    anliegenLeiblichenKindes := .nein }

/-- Teil 1: Stefan erfüllt Alter (36, älter als Jonas), ist als Ehegatte allein annahmeberechtigt, weil er
    das leibliche Kind seiner Ehegattin annimmt (§ 191 Abs 2). Der Vertrag wird für Jonas von der
    Vertreterin geschlossen (§ 192 Abs 3), Peters Zustimmung fehlt, ist aber ersetzbar. Einziges
    Hindernis ist Peters Zustimmung (`bewilligbar = Wertung.nein`); bliebe offen, ob Peters Weigerung
    gerechtfertigt ist, stünde `Stand.ersetzbarkeitOffen` fest und die Zustimmung fehlte dennoch.
    **Wertungsannahmen:** wie in `lage` und `peterVerweigert`. -/
theorem peter_verweigert :
    stefan.mindestalter vertragstag = true ∧ stefan.aelterAls jonas.geburt = true ∧
    jonas.schliesst vertragstag = .gesetzlicherVertreter ∧
    peterVerweigert.stand = .ersetzbar ∧
    ({ art := .eltern } : Zustimmungsberechtigter).stand = .ersetzbarkeitOffen ∧
    lage.hindernisse = [.zustimmungFehlt .eltern] ∧ lage.bewilligbar = .nein := by
  decide

/-- Hat das Gericht Peters Zustimmung ersetzt (§ 195 Abs 3), steht der Bewilligung im Modell nichts
    mehr entgegen (`Wertung.ja`). Bleibt dagegen ungeprüft, ob ein überwiegendes Anliegen von Stefans
    leiblicher Tochter Lea entgegensteht (`anliegenLeiblichenKindes := Wertung.offen`), bleibt das Ergebnis
    ehrlich `Wertung.offen`. **Wertungsannahmen:** `wohlUndBeziehung := Wertung.ja`,
    `anliegenLeiblichenKindes := Wertung.nein` (im ersten Teil). -/
theorem nach_ersetzung_bewilligbar :
    ({ lage with zustimmungen := { peterVerweigert with gerichtlichErsetzt := true } :: zMara } : Lage).bewilligbar
      = .ja ∧
    ({ lage with zustimmungen := { peterVerweigert with gerichtlichErsetzt := true } :: zMara,
                 anliegenLeiblichenKindes := .offen } : Lage).bewilligbar
      = .offen := by
  decide

/-- Variante: Peters Aufenthalt ist seit sieben Monaten unbekannt: Sein Zustimmungsrecht entfällt
    (§ 195 Abs 2), die Annahme ist ohne Ersetzung bewilligbar (`Wertung.ja` unter den Wertungsannahmen
    von `lage`: `wohlUndBeziehung := Wertung.ja`, `anliegenLeiblichenKindes := Wertung.nein`). -/
theorem variante_aufenthalt_unbekannt :
    ({ peterVerweigert with aufenthaltUnbekanntMonate := 7 } : Zustimmungsberechtigter).stand = .entfallen ∧
    ({ lage with zustimmungen := { peterVerweigert with aufenthaltUnbekanntMonate := 7 } :: zMara } : Lage).bewilligbar
      = .ja := by
  decide

/-- Variante: Stefan ist erst 24. Dann steht § 193 Abs 1 feststehend entgegen (`Wertung.nein`), auch wenn
    Peter zustimmt und selbst bei offenen Wertungen. -/
def lageZuJung : Lage :=
  { lage with antrag := { erster := { geburt := ⟨2002, 3, 12⟩ }, ehe := .verheiratet { leiblichesKindDesAnderen := true } },
              zustimmungen := { peterVerweigert with zugestimmt := true } :: zMara }

theorem variante_zu_jung :
    lageZuJung.hindernisse = [.unter25] ∧ lageZuJung.bewilligbar = .nein ∧
    ({ lageZuJung with wohlUndBeziehung := .offen, anliegenLeiblichenKindes := .offen } : Lage).bewilligbar = .nein := by
  decide

/-- Anhörung (§ 196): Beim 12-jährigen Jonas hat er selbst ein Recht auf Anhörung, dazu der
    Kinder- und Jugendhilfeträger und gegebenenfalls Pflegeeltern oder der Heimleiter. -/
theorem anhoerung_jonas :
    anhoerungsArten jonas vertragstag = [.wahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] := by
  decide

/-- Teil 2 (Wirkung auf die Familie, § 197 Abs 4, § 198): Erlischt die Beziehung zu Peter (dem anderen
    Elternteil), bleibt die zu Mara; Peters Unterhaltspflicht bleibt aufrecht, steht aber im Rang hinter
    der von Stefan. -/
theorem wirkung_familie :
    erloschen (.partnerKind .vater) = ⟨false, true⟩ ∧ nachAnnahme (.partnerKind .vater) = ⟨true, true, false⟩ ∧
    (Annahmeart.partnerKind .vater).nichtVerdraengt = some .mutter ∧
    rang .wahleltern < rang .leiblicheEltern := by
  decide

/-- Teil 3 (Namen, § 157 Abs 2, § 155 Abs 1): Die Annahme ist ein Anlass, den Namen des Kindes erneut zu
    bestimmen, auch wenn er schon einmal bestimmt war; wird der gemeinsame Name Huber der Eltern
    bestimmt, heißt Jonas Huber. Ohne Bestimmung bleibt es beim bisherigen Namen Berger (das ist nicht
    `kindName`, das den Namen bei der Geburt beschreibt). -/
theorem jonas_name :
    Name.kindNeubestimmungZulaessig true false false true = true ∧
    Name.kindName (some ["Huber"]) [] ["Huber"] ["Huber"] (some ["Huber"]) = some ["Huber"] := by
  decide

/-- Teil 4 (Erbrecht): Nach Stefan (id 1) erben Mara (Ehegattin), Jonas (id 2) und Lea (id 3) je ein
    Drittel (§ 744 Abs 1 ABGB, § 197 Abs 1). -/
def erbfallStefan : Erbfall :=
  { ehegatte := some ⟨true, false, false, false⟩, ersteLinie := [.lebend 2, .lebend 3],
    zweiteLinie := leereZweiteLinie, dritteLinie := leereDritteLinie, vierteLinie := leereVierteLinie,
    lebensgefaehrte := none }

/-- Nach Peter (leiblicher Vater, mit seinem anderen Kind Anna, id 4) erbt Jonas (id 2) die Hälfte
    (§ 199 Abs 1). -/
def erbfallPeter : Erbfall := erbfallNachElternteil 2 4

/-- Nach Jonas selbst (kinderlos, unverheiratet): Stefan (id 1) und Mara (id 5) je zur Hälfte, Peter
    (id 6) nichts (§ 199 Abs 3 und Abs 2); stirbt Stefan vor Jonas, erben Lea (id 3) und Mara je die
    Hälfte; fehlt auch Lea, erben Mara und Peter je die Hälfte. -/
def erbfallJonas : Erbfall := erbfallWahlkind (zweiteLinieEinzeln (lebt 1) (lebt 5) (lebt 6))

/-- Stefan ist vor Jonas gestorben, seine Tochter Lea (id 3) lebt: Sie bildet den Stamm der
    annehmenden Person. -/
def erbfallJonasOhneStefan : Erbfall :=
  erbfallWahlkind (zweiteLinieEinzeln (.vorverstorben [.lebend 3]) (lebt 5) (lebt 6))

/-- Stefan ist vor Jonas gestorben und hat keine anderen Nachkommen als Jonas. -/
def erbfallJonasOhneStefanUndLea : Erbfall :=
  erbfallWahlkind (zweiteLinieEinzeln leer (lebt 5) (lebt 6))

theorem jonas_erbt_beide_seiten :
    (erbquoteVon .ehegatte (gesetzlicheErbfolge erbfallStefan)).gleich Quote.drittel ∧
    (erbquoteVon (.verwandter 2) (gesetzlicheErbfolge erbfallStefan)).gleich Quote.drittel ∧
    (erbquoteVon (.verwandter 3) (gesetzlicheErbfolge erbfallStefan)).gleich Quote.drittel ∧
    (erbquoteVon (.verwandter 2) (gesetzlicheErbfolge erbfallPeter)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 1) (gesetzlicheErbfolge erbfallJonas)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 5) (gesetzlicheErbfolge erbfallJonas)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 6) (gesetzlicheErbfolge erbfallJonas)).gleich Quote.null ∧
    (erbquoteVon (.verwandter 3) (gesetzlicheErbfolge erbfallJonasOhneStefan)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 5) (gesetzlicheErbfolge erbfallJonasOhneStefan)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 6) (gesetzlicheErbfolge erbfallJonasOhneStefan)).gleich Quote.null ∧
    (erbquoteVon (.verwandter 5) (gesetzlicheErbfolge erbfallJonasOhneStefanUndLea)).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 6) (gesetzlicheErbfolge erbfallJonasOhneStefanUndLea)).gleich Quote.halb := by
  decide

/-- Teil 5 (Variante Erwachsenenadoption): Walter (geboren 1950, ledig) nimmt Karl (geboren 1985, seit
    Jahren in seinem Haushalt) an. Karl ist entscheidungsfähig und schließt selbst. Bei ungeprüftem Nachweis
    bleibt die Lage `Wertung.offen`; ohne Nachweis (`engesVerhaeltnisNachgewiesen := Wertung.nein`) steht
    § 194 Abs 1 Satz 2 feststehend entgegen; mit dem Nachweis (`Wertung.ja`, hier fünf Jahre häusliche
    Gemeinschaft) und verneintem entgegenstehendem Anliegen leiblicher Kinder
    (`anliegenLeiblichenKindes := Wertung.nein`) sowie ohne Zustimmungsrechte der Eltern (nur Anhörung,
    § 196 Abs 1 Z 2) ist die Annahme bewilligbar (`Wertung.ja`). Nach der Annahme durch einen einzelnen
    Wahlvater erlischt die Beziehung zum leiblichen Vater nur nach Maßgabe von § 197 Abs 3; die leibliche
    Mutter ist nicht verdrängt. -/
def lageErwachsener : Lage :=
  { antrag := { erster := { geburt := ⟨1950, 1, 1⟩ } }
    wahlkind := { geburt := ⟨1985, 7, 1⟩ }
    stichtag := vertragstag
    anliegenLeiblichenKindes := .nein }

theorem erwachsenenadoption :
    lageErwachsener.bewilligbar = .offen ∧
    ({ lageErwachsener with engesVerhaeltnisNachgewiesen := .nein } : Lage).hindernisse =
      [.keinNachweisEngesVerhaeltnis] ∧
    ({ lageErwachsener with engesVerhaeltnisNachgewiesen := .ja } : Lage).bewilligbar = .ja ∧
    lageErwachsener.wahlkind.schliesst vertragstag = .wahlkindSelbst ∧
    anhoerungsArten lageErwachsener.wahlkind vertragstag =
      [.elternVolljaehrigesWahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] ∧
    erloschen (.einzelnerWahlvater false) = ⟨false, true⟩ := by
  decide

/-- Teil 6 (Ende): Stefan und Jonas beantragen gemeinsam die Aufhebung (§ 201 Abs 1 Z 4): feststehend
    aufhebbar (`Wertung.ja`), auch wenn übrige Wertungen offen bleiben; mit der Rechtskraft erlöschen die
    Beziehungen zu den Wahleltern und leben die zu den leiblichen Eltern wieder auf (§ 202). Ohne Grund
    (ausdrückliche Wertungsannahmen: `namensOderSchein := Wertung.nein`,
    `wohlErnstlichGefaehrdet := Wertung.nein`) wäre die Beendigung unzulässig (§ 203, `Wertung.nein`);
    bleiben die Wertungen offen, liefert `beendigungZulaessig {} {}` ehrlich `Wertung.offen`. -/
theorem aufhebung_jonas :
    aufhebbar { beideBeantragen := true } = .ja ∧
    nachAufhebung (.partnerKind .vater) (nachAnnahme (.partnerKind .vater)) = ⟨false, true, true⟩ ∧
    beendigungZulaessig { namensOderSchein := .nein } { wohlErnstlichGefaehrdet := .nein } = .nein ∧
    beendigungZulaessig {} {} = .offen := by
  decide

end AustrianLawLean.Faelle.Stiefkindadoption
