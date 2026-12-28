# Review Grundverkehr: Geltungsbereich, Begriffe und weitere Ausnahmen (NÖ GVG 2007, Bgld. GVG 2007)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser, nur Niederösterreich und Burgenland (Kärnten und Oberösterreich sind hier nicht geprüft). Zuerst wurden die
RIS-Gesamtfassungen gelesen (Fassung 26. 12. 2026) und die Fälle selbst beantwortet, dann die Module. Nichts gebaut und kein
Lean-Lauf; die Beispiele sind von Hand aus den Definitionen abgeleitet. Kein Abruf aus Netz oder RIS; die Judikatur wurde
nicht neu geprüft.

Pfade: `NA` = AustrianLawLean/NoeGVG/Ausnahmen.lean, `BA` = AustrianLawLean/BglGVG/Ausnahmen.lean,
`F` = AustrianLawLean/Fragen/GrundverkehrAusnahmen.lean.

## Was stimmt

* Die Zitate „…“ in den Köpfen von `NA` und `BA` stehen im Gesetzestext (maschinell verglichen, Leerraum und
  Ziffernzählung ausgenommen).
* Brache (NÖ § 3 Z 1): land- und forstwirtschaftlich, solange gewidmet und nicht rechtmäßig anders verwendet; Eisenbahnbuch
  geht vor (`landForst`).
* Bewohnter Hof außerhalb des Baulands im Betrieb (Bgld § 2 Abs 2 und 5): landwirtschaftlich, kein Baugrundstück.
* NÖ § 5 Abs 1 Z 1 wirkt nur bei Eigentum (eine Verpachtung ist nicht erfasst), Z 2 nimmt ein reines Wegerecht aus.
* Privatzimmer im Burgenland ist kein Freizeitwohnsitz.
* Grenztage 6./7. Mai 2019 (NÖ) und 31. 12. 2013/1. 1. 2014 (Bgld) sind durch Beispiele gesichert.

## Klasse 1 (falsches Ergebnis)

**K1-1. Ein Umgehungsgeschäft ist auch dann „genehmigungspflichtig“, wenn § 5 es befreit.** `NA`,
`anderesGeschaeftPflichtig`. § 5 Abs 1 befreit „ein Rechtsgeschäft nach § 4“, also auch eines nach § 4 Abs 2. Die Funktion
kennt keine Ausnahme, der Docstring fragt aber, ob das Geschäft eine Genehmigung braucht. Gegenbeispiel: Vater und Tochter
schließen über einen Acker ein Geschäft, das wirtschaftlich einer Übertragung gleichkommt:
`anderesGeschaeftPflichtig true .ja = .ja`, nach § 5 Abs 1 Z 5 ist es genehmigungsfrei (ebenso bei Z 3, 4, 7 bis 9, soweit
ihre Voraussetzungen passen). `ergebnis` in `NA` hat keinen Weg für Umgehungsgeschäfte, fängt das also nicht auf.
Vorschlag: die Ausnahme als Eingabe davorschalten (feststehende Ausnahme gibt `.nein`, auch bei offenem Zweck), oder die
Funktion nach dem benennen, was sie sagt (nur „gleicher Zweck im Sinn des § 4 Abs 2, ohne § 5“), samt Docstring.

## Klasse 2 (zu fest, widersprüchlich oder irreführend)

**K2-1. Ausländer und „weder noch“: zwei Module, zwei Antworten.** `BA`, `unterliegt`, gibt `.offen`. Der Docstring von
`BglGVG.Auslaender.genehmigungNoetig` sagt, solche Grundstücke gehen als `erwerbNach4Oder7 = false` ein, also sicher
nicht erfasst. Der Modulkopf dort verweist jetzt für § 1 Abs 3 auf `BA.unterliegt`, dessen `.offen` sich nicht in dieses
`Bool` übersetzen lässt. Dazu:

* Die Lesart in `BA` nennt keinen Grund. Der Wortlaut des Abs 3 („unterliegen nicht“) unterscheidet nicht nach dem
  Erwerber, und bei Z 1 (Eisenbahnbuch) liest das Modell ihn so, auch gegen Abs 2 Z 3 (`eisenbahn_nie`). Für `.offen` bei
  Z 2 spricht nur, dass Abs 2 Z 3 sonst neben Z 1 und 2 keinen eigenen Inhalt hätte. Das gehört in die Lesart.
* Die Antwort von `F.frage_bgld_auslaender_brache` („Offen“) legt nahe, es könnte eine Genehmigung nötig sein. Eine solche
  Pflicht gibt es nicht: § 11 Abs 1 erfasst nur „Rechtserwerbe gemäß §§ 4 oder 7“, also land- und forstwirtschaftliche
  Grundstücke und Baugrundstücke. Die Frage sollte das sagen (offen ist nur, ob das Gesetz sonst gilt), oder `Auslaender`
  und `BA` werden auf eine Linie gebracht.

## Klasse 3 (Behauptung weiter als Text oder Beweis)

**K3-1. „Außerhalb der Wohnung entsteht kein Freizeitwohnsitz“.** `BA`, Docstring von `nur_wohnung`. § 2 Abs 6 nimmt nur
drei Gruppen aus. Ein Wohnwagen, ein privat geführtes Erholungsheim oder ein Zimmer, das weder Gastgewerbe noch
Privatzimmervermietung ist, kann Freizeitwohnsitz sein. Der Satz gilt nur, weil `Unterkunft` vier Werte hat und alles
Übrige unter `.wohnung` fallen muss, was der Name nicht sagt. Vorschlag: Konstruktor `.sonstige` nennen (oder im
Docstring von `.wohnung` „jede andere Unterkunft“) und den Satz als „die drei ausgenommenen Arten“ formulieren.

**K3-2. „nach raumplanungsrechtlichen Vorschriften“ fällt still weg.** `BA`, `unterliegt`. § 1 Abs 3 Z 2 knüpft die
Ausnahme an die Einordnung „nach raumplanungsrechtlichen Vorschriften“; das Modell stellt auf die tatsächliche Nutzung
nach § 2 Abs 2 ab. Bei einem als Grünland gewidmeten, nie genutzten Grundstück sagt es für Inländer fest `.nein`. Die
Lesart ist vertretbar (§ 2 Abs 2 stellt auf die Nutzung ab), gehört aber unter `## Lesarten` und in die Zitatauswertung.

## Klasse 4 (Prosa, Randfälle)

* **K4-1.** `BglGVG.Genehmigung`, Feld `Erwerb.landwirtschaftlich`: „die Begriffsbestimmung in § 2 ist nicht modelliert“
  ist überholt (`BA.landForst`).
* **K4-2.** `NA`, `Zusatz`/`ergebnis`: `art := .eigentum` mit `nurDienstbarkeiten := true` ergibt `frei`. Eine
  Eigentumsübertragung ist nie „ausschließlich die Einräumung“ solcher Rechte; die Eingabe ist widersprüchlich und sollte
  abgefangen oder im Feld benannt werden.
* **K4-3.** `BA`, `Grundstueck.bauland`: § 2 Abs 5 Z 1 nennt „Grundstücke oder Grundstücksteile“. Bei teilweise gewidmetem
  Grundstück verliert `bauland := true` den landwirtschaftlich genutzten Rest. Hinweis „je Grundstücksteil anwenden“ fehlt.
* **K4-4.** `F.frage_noe_brache`: Die Antwort lässt die Voraussetzung weg, die der Modulkopf selbst verlangt: Das
  Grundstück gehörte zu einem Betrieb oder wurde genutzt (`.nie` ergibt `false`). „Seit Jahren brachliegt“ deckt das nicht
  sicher ab. Außerdem ist die Grünland-Widmung eine von drei.
* **K4-5.** `nie_beides`, `eisenbahn_nie` (beide Länder) und `aussetzung_endet_nicht` entfalten nur die Definition, stehen
  aber ohne diesen Hinweis als Schlüsselsätze in der Modultabelle.
* **K4-6.** NÖ § 14 (Feststellung der Grundverkehrsbehörde, ob ein land- und forstwirtschaftliches Grundstück vorliegt)
  fehlt unter `## Nicht modelliert` von `NA`; `landForst` sagt nichts über eine solche Entscheidung.

## Nachgelesen: Abschnitte „ohne Wirkung“ im Prüfblatt

* Bgld § 34: kein Tag für das Inkrafttreten des Gesetzes selbst; Abs 2 nennt von § 2 nur Abs 9 für den 1. 1. 2014. Die
  Grenze 1. 1. 2014 in `BA` folgt also der RIS-Fassung des ganzen § 2 und ist vorsichtig (`none` davor), kein Fehler.
* Bgld § 10: Ausnahmen von der Erklärungspflicht; verwendet den Freizeitwohnsitz, ändert an den neuen Funktionen nichts.
* NÖ § 14: ändert keine Rechnung, siehe K4-6.
* NÖ § 40: keine weiteren Termine für §§ 2 bis 5; bestätigt.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| K1-1 | `anderesGeschaeftPflichtig` hat die Eingabe `ausgenommen`; Satz `ausnahme_auch_bei_umgehung` mit Beispiel. |
| K2-1 | Lesart in `BglGVG/Ausnahmen` begründet, mit § 11 Abs 1; die Frage sagt, dass dafür keine Ausländergenehmigung verlangt ist. |
| K3-1 | Konstruktor `.wohnung` heißt `.sonstige`; der Satz heißt `ausgenommene_arten` und nennt nur die drei Arten. |
| K3-2 | Als Lesart im Kopf ausgewiesen. |
| K4-1 | Docstring in `BglGVG/Genehmigung` verweist auf `landForst`. |
| K4-2 | Z 2 wirkt nicht bei Eigentum; Satz `dienstbarkeit_nicht_bei_eigentum`. |
| K4-3 | Lesart zu Grundstücksteilen im Kopf. |
| K4-4 | Frage nennt den früher bewirtschafteten Acker und alle drei Widmungen. |
| K4-5 | Die entfaltenden Sätze sind als ausgewiesen bezeichnet; die Modultabellen nennen andere Sätze. |
| K4-6 | § 14 unter „Nicht modelliert“. |
