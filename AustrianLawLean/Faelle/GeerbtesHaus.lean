import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.ABGB.Nachbarrecht
import AustrianLawLean.ABGB.Dienstbarkeiten

/-!
# Fall 1.5: Das geerbte Haus zu dritt

## Sachverhalt

Hilde stirbt und hinterlässt in ihrem Testament das Familienhaus in Graz, Wert **480 000 Euro**
(`48 000 000` Cent), ihren drei Kindern zu ungleichen Anteilen: **Anna** zur Hälfte (6 von 12), **Ben**
zu einem Drittel (4 von 12) und **Cora** zu einem Sechstel (2 von 12). Die drei bilden eine
Gemeinschaft (§ 825 ABGB, Grund: letzte Willenserklärung). Es folgt ein Jahr voller Fragen:

1. **Dachstuhl:** Der Dachstuhl muss für **90 000 Euro** saniert werden. Ben und Cora wollen es,
   Anna ist dagegen. Zwei der drei Geschwister sind dafür; reicht das? Und wenn Anna und Ben dafür
   sind? Wer zahlt wie viel?
2. **Vermietung und Zubau:** Anna will die Erdgeschosswohnung vermieten, Ben ist dagegen, Cora dafür.
   Kann Anna allein vermieten? Später beschließen Anna und Ben einen Zubau (Wintergarten), Cora ist
   dagegen. Was kann Cora tun?
3. **Teilungsklage:** Cora will raus. Kann sie das verlangen, obwohl sie nur ein Sechstel hält? Das
   Haus lässt sich nicht ohne beträchtlichen Wertverlust teilen. Was bekommt jeder aus dem Erlös von
   480 000 Euro? Kann Cora stattdessen ihren Anteil an einen Dritten verkaufen?
4. **Der Nachbarbaum:** Die Nachbarin Huber hat einen großen Walnussbaum. Seine Äste hängen über den
   Garten, seine Wurzeln heben die Terrasse. Der Schnitt kostet **800 Euro**; die Terrasse ist
   schon beschädigt. Darf das Haus die Äste kappen? Wer trägt die Kosten? Außerdem nimmt der Baum dem
   Wohnzimmer das ganze Licht. Und von Hubers Haus löst sich ein Ziegel und beschädigt Annas Auto.
5. **Dienstbarkeit und Wohnungsrecht:** Hilde hatte Huber ein Geh- und Fahrrecht über den Hof
   eingeräumt. Huber fährt neuerdings mit einem Lkw. Anna will allein auf Feststellung klagen, dass
   das Recht nicht besteht. Und Tante Frieda hat ein Recht, die Erdgeschosswohnung zu bewohnen.

## Was der Fall zeigt

Der Fall verbindet die drei neuen Module von AP 6 (`ABGB/Miteigentum.lean`,
`ABGB/Nachbarrecht.lean`, `ABGB/Dienstbarkeiten.lean`) mit dem Erbfall im Hintergrund (Fall 1.2,
`Faelle/ErbfallPatchwork.lean`, behandelt die Verteilung der Verlassenschaft selbst).

* **Anteile, nicht Köpfe:** Ben und Cora (zwei von drei Köpfen) halten nur die Hälfte der Anteile;
  der Dachstuhl ist damit nicht beschlossen, es entscheiden Los, Schiedsmann oder Richter (§ 835).
  Mit Anna und Ben, die zusammen zehn Zwölftel halten, ist es beschlossen. Anna mit jedem der beiden
  anderen hat die Mehrheit (`dach_und_vermietung`).
* **Lasten nach Anteilen:** 45 000, 30 000 und 15 000 Euro (§ 839), ohne Rest.
* **Zubau mit Überstimmten:** Cora kann bei einer wichtigen Veränderung Sicherstellung oder den
  Austritt verlangen (§ 834). Der Zubau ist damit noch nicht beschlossen: Will sie nicht austreten,
  entscheiden Los, Schiedsmann oder Richter, ob er stattfindet (§ 835; OGH RS0013692;
  `zubau_und_teilung`, `Miteigentum.wichtige_veraenderung_nie_allein_mit_mehrheit`).
* **Teilung:** Der Anspruch auf Aufhebung hängt nicht vom Anteil ab (§ 830); das nicht teilbare Haus
  wird versteigert (§ 843), der Erlös geht nach Anteilen: 240 000, 160 000 und 80 000 Euro.
* **Baum:** Die überhängenden Äste und die Wurzeln dürfen entfernt werden (§ 422 Abs 1), vorbehaltlich
  des Baumschutzes. Wegen des Schadens trägt Frau Huber 400 Euro, das Haus 400 Euro (§ 422 Abs 2). Das
  Licht ist nur untersagbar, wenn das Maß überschritten und die Benutzung unzumutbar beeinträchtigt
  ist (`baum_und_ziegel`).
* **Alle gemeinsam, aber nur für die Feststellung:** Die Feststellungsklage, dass Hubers Recht nicht
  besteht, braucht nach RS0101793 alle drei Miteigentümer; Anna allein ist unzulässig. Gegen die
  Überschreitung des Rechts durch den Lkw-Verkehr (Eigentumsfreiheitsklage auf Unterlassung) kann
  jeder Miteigentümer allein klagen (RS0012137, `Dienstbarkeiten.einzelner_klaeger_legitimiert`).
  Der Fall nimmt an, dass Hubers Recht im Grundbuch eingetragen und daher dinglich ist. Frieda hat
  ein Wohnungsrecht, keinen Fruchtgenuss, solange ihr nicht alle bewohnbaren Teile ohne
  Einschränkung überlassen sind (`servitut_und_wohnrecht`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: ABGB § 825 (`NOR12018549`), § 828 (`NOR40030007`), § 829 (`NOR12018552`), § 830
(`NOR12018553`), § 833 (`NOR12018556`), § 834 (`NOR12018557`), § 835 (`NOR12018558`), § 839
(`NOR12018562`), § 843 (`NOR12018566`), § 364 (`NOR40045307`), § 422 (`NOR40045308`), § 1319
(`NOR12019062`), § 472 (`NOR12018200`), § 484 (`NOR12018212`), § 521 (`NOR12018248`).

## Nicht modelliert

* Die Erbquoten und die Annahme der Erbschaft, die Einantwortung und die Grundbuchseintragung
  (Fall 1.2 und AP 7). Der Wert des Hauses ist angenommen.
* Ob Vermietung, Dachsanierung und Zubau ordentliche Verwaltung oder wichtige Veränderung sind: im
  Fall angenommen (Dach und Vermietung ordentlich, Zubau wichtig); das Gesetz sagt es nicht.
* Sicherstellung im Einzelnen, Vorkaufsrechte, die Durchführung der Versteigerung (EO), Steuern
  und Gebühren, ein Baumschutzgesetz (hier angenommen: keines), Laub, Verjährung.
* Wer im Fall des Ziegels „Besitzer“ ist, das Verschulden im Einzelnen und die Höhe des Schadens.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.GeerbtesHaus

open ABGB

/-- Die Geschwister: Anna 6, Ben 4, Cora 2 Zwölftel, mit ihren Stimmen für eine Maßnahme. -/
def drei (anna ben cora : Bool) : List Miteigentum.Teilhaber :=
  [⟨6, anna⟩, ⟨4, ben⟩, ⟨2, cora⟩]

/-- Die Anteile der Geschwister in Zwölfteln. -/
def anteile : List Nat := [6, 4, 2]

/-- Teil 1 und 2: Der Dachstuhl (ordentliche Verwaltung, Annahme). Ben und Cora allein (zwei Köpfe,
    sechs Zwölftel) haben keine Mehrheit: Gleichstand, es entscheiden Los, Schiedsmann oder Richter
    (§ 835). Anna und Ben (zehn Zwölftel) haben sie. Die Lasten von 90 000 Euro (9 000 000 Cent)
    verteilen sich 4 500 000, 3 000 000 und 1 500 000 Cent. Anna allein vermietet nicht, Anna mit
    Cora (oder Ben) schon. -/
theorem dach_und_vermietung :
    Miteigentum.beschluss .ordentlich (drei false true true)
      = .losSchiedsmannOderRichter ∧
    Miteigentum.beschluss .ordentlich (drei true true false) = .beschlossen ∧
    Miteigentum.verteile 9000000 anteile = [4500000, 3000000, 1500000] ∧
    Miteigentum.verteilungsrest 9000000 anteile = 0 ∧
    Miteigentum.beschluss .ordentlich (drei true false false)
      = .losSchiedsmannOderRichter ∧
    (∀ b c : Bool, (b = true ∨ c = true) →
      Miteigentum.beschluss .ordentlich (drei true b c) = .beschlossen) := by
  decide

/-- Teil 2 und 3: Den Zubau von Anna und Ben beschließen zehn Zwölftel, Cora wird überstimmt: Sie
    kann Sicherstellung oder Austritt verlangen (§ 834). Cora kann die Aufhebung verlangen (§ 830),
    das Haus wird verkauft (§ 843), der Erlös von 48 000 000 Cent geht an 24 000 000, 16 000 000
    und 8 000 000 Cent. Ihren Anteil darf sie auch verkaufen, solange sie die Rechte der anderen
    nicht verletzt (§ 829); ob ein Vorkaufsrecht besteht, ist nicht modelliert. -/
theorem zubau_und_teilung :
    Miteigentum.beschluss .wichtigeVeraenderung (drei true true false)
      = .ueberstimmteKoennenSicherstellungOderAustritt ∧
    Miteigentum.aufhebung 2 false false = .anspruch ∧
    Miteigentum.teilungsart false = .feilbietung ∧
    Miteigentum.verteile 48000000 anteile = [24000000, 16000000, 8000000] ∧
    Miteigentum.verteilungsrest 48000000 anteile = 0 ∧
    Miteigentum.darfUeberEigenenAnteilVerfuegen false = true ∧
    Miteigentum.alleinVeraenderung false true = some false := by
  decide

/-- Der Walnussbaum von Frau Huber: Äste hängen über, Wurzeln dringen ein, keine
    Baumschutzvorschrift (Annahme). **Angenommen (Wertung):** Lichtentzug überschreitet das Maß des § 364
    Abs 2 (`ueberMassDesAbs2 := .ja`) und beeinträchtigt unzumutbar (`unzumutbar := .ja`). -/
def walnuss : Nachbarrecht.Baum :=
  { aesteHaengenUeber := true, wurzelnDringenEin := true,
    entzugVonLichtOderLuft := true, ueberMassDesAbs2 := .ja, unzumutbar := .ja }

/-- Teil 4: Die Äste und Wurzeln dürfen fachgerecht entfernt werden (§ 422 Abs 1). Weil die Terrasse
    beschädigt ist, trägt Frau Huber die Hälfte der 80 000 Cent, das Haus die andere Hälfte
    (§ 422 Abs 2). Der Entzug des Lichts ist untersagbar (`ja`, § 364 Abs 3), wenn das Maß überschritten
    und die Benutzung unzumutbar beeinträchtigt ist (**Angenommen (Wertung):** `ueberMassDesAbs2 := .ja`,
    `unzumutbar := .ja`); ist die Beeinträchtigung zumutbar (`unzumutbar := .nein`), ist der Entzug nicht
    untersagbar (`nein`), bleibt die Unzumutbarkeit offen, liefert das Modell `offen`. Der Ziegel von
    Hubers Dach: Ablösung eines Gebäudeteils wegen Mangels, ohne Sorgfaltsbeweis haftet der Besitzer
    (§ 1319). -/
theorem baum_und_ziegel :
    Nachbarrecht.schnittErlaubnis walnuss = .erlaubtFachgerechtUndSchonend ∧
    Nachbarrecht.schnittErlaubnis { walnuss with baumschutzvorschrift := true }
      = .baumschutzPruefen ∧
    Nachbarrecht.kostenAnteilBaumeigentuemer 80000 true = 40000 ∧
    Nachbarrecht.kostenAnteilBeeintraechtigter 80000 true = 40000 ∧
    Nachbarrecht.lichtUntersagbar walnuss = .ja ∧
    Nachbarrecht.lichtUntersagbar { walnuss with unzumutbar := .nein } = .nein ∧
    Nachbarrecht.lichtUntersagbar { walnuss with unzumutbar := .offen } = .offen ∧
    Nachbarrecht.gebaeudehaftung ⟨true, true, false⟩ = .haftet ∧
    Nachbarrecht.gebaeudehaftung ⟨true, true, true⟩ = .entlastet := by
  decide

/-- Teil 5: Hubers Recht ist ein dingliches, gegen jeden Besitzer wirksames Recht (§ 472). Ein
    Lkw-Verkehr über dem Bestellten ist eine Erweiterung (§ 484, im Modell: Umfang 10 Fahrten
    bestellt, 15 genutzt). Die Feststellungsklage braucht alle drei Miteigentümer, Anna allein
    ist unzulässig (RS0101793). Friedas Recht an der Erdgeschosswohnung ist ein Wohnungsrecht, erst
    bei Überlassung aller bewohnbaren Teile ohne Einschränkung ein Fruchtgenuss (§ 521). -/
theorem servitut_und_wohnrecht :
    Dienstbarkeiten.wirktGegenJedenBesitzer .dinglich = some true ∧
    Dienstbarkeiten.ausuebungZulaessig 10 10 = true ∧
    Dienstbarkeiten.ausuebungZulaessig 10 15 = false ∧
    Dienstbarkeiten.feststellungsklageZulaessig true true = true ∧
    Dienstbarkeiten.feststellungsklageZulaessig false true = false ∧
    Dienstbarkeiten.wohnrechtArt false false = .wohnungsrecht ∧
    Dienstbarkeiten.wohnrechtArt true true = .fruchtgenuss := by
  decide

/-- Das Hauptergebnis: Ohne Annas Stimme gibt es in der ordentlichen Verwaltung nie eine
    Mehrheit, denn Ben und Cora halten zusammen nur die Hälfte der Anteile. -/
theorem ohne_anna_keine_mehrheit (b c : Bool) :
    Miteigentum.beschluss .ordentlich (drei false b c) ≠ .beschlossen := by
  cases b <;> cases c <;> decide

end AustrianLawLean.Faelle.GeerbtesHaus
