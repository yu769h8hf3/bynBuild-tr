package com.example.translator

import android.os.Bundle
import android.widget.ArrayAdapter
import androidx.activity.viewModels
import androidx.appcompat.app.AppCompatActivity
import com.example.translator.databinding.ActivityMain
import com.example.translator.ui.MainViewModel

class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMain
    private val viewModel: MainViewModel by viewModels()

    private val languages = listOf("العربية", "الإنجليزية", "الإفرنسية", "الإسبانية", "الألمانية")

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMain.inflate(layoutInflater)
        setContentView(binding.root)

        setupSpinners()
        setupListeners()
        observeViewModel()
    }

    private fun setupSpinners() {
        val adapter = ArrayAdapter(this, android.R.layout.simple_spinner_item, languages)
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item)

        binding.spinnerSourceLang.adapter = adapter
        binding.spinnerTargetLang.adapter = adapter

        // تعيين قيم افتراضية مختلفة
        if (languages.size > 1) {
            binding.spinnerSourceLang.setSelection(0) // العربية
            binding.spinnerTargetLang.setSelection(1) // الإنجليزية
        }
    }

    private fun setupListeners() {
        binding.btnTranslate.setOnClickListener {
            val text = binding.etSourceText.text.toString()
            val srcLang = binding.spinnerSourceLang.selectedItem.toString()
            val tgtLang = binding.spinnerTargetLang.selectedItem.toString()

            viewModel.translate(text, srcLang, tgtLang)
        }

        binding.btnSwap.setOnClickListener {
            val sourcePos = binding.spinnerSourceLang.selectedItemPosition
            val targetPos = binding.spinnerTargetLang.selectedItemPosition

            binding.spinnerSourceLang.setSelection(targetPos)
            binding.spinnerTargetLang.setSelection(sourcePos)

            val tempText = binding.etSourceText.text.toString()
            binding.etSourceText.setText(binding.etTargetText.text.toString())
            binding.etTargetText.setText(tempText)
        }
    }

    private fun observeViewModel() {
        viewModel.translatedText.observe(this) { translated ->
            binding.etTargetText.setText(translated)
        }
    }
}