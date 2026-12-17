# Esempi Typst per le specifiche

Esempi usati nei corsi [AuroraForma](https://auroraforma.it) per scrivere specifiche dei requisiti con [Typst](https://typst.app). L'azienda (ACME Srl) e i dati sono inventati.

```
01-primo-documento/
  prova.typ          il primo documento: titolo, testo, elenco, tabella, immagine
  logo.png           l'immagine usata in prova.typ
02-specifica-con-template/
  template.typ       template aziendale: intestazione, piè di pagina, riquadro del titolo,
                     funzione `requisito` («dato · quando · allora»)
  specifica.typ      una specifica che usa il template: due requisiti e il fuori perimetro
```

Ogni cartella si compila da sola. I PDF già compilati sono accanto ai sorgenti.

## Come si compila

1. Installate Typst: <https://github.com/typst/typst#installation> (oppure usate l'editor online <https://typst.app>).
2. Da terminale, in questa cartella:

```sh
typst compile 01-primo-documento/prova.typ               # crea prova.pdf
typst compile 02-specifica-con-template/specifica.typ    # crea specifica.pdf
typst watch 02-specifica-con-template/specifica.typ      # ricompila a ogni salvataggio
```

In VS Code l'estensione **Tinymist** mostra l'anteprima mentre scrivete.

## Usarlo per la vostra azienda

Il template si cambia in un punto solo: colori, logo e piè di pagina sono in cima a `02-specifica-con-template/template.typ`. I documenti (`specifica.typ`) restano uguali e prendono la nuova grafica.

Il font è Helvetica Neue dove c'è (macOS), altrimenti Helvetica o Arial.
